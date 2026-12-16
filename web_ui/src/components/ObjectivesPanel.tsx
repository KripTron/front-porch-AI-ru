// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Chat tools Objectives section — desktop sidebar parity: NSFW Tasks switch,
// generate-with-count, and a manual add-task row. Extracted from ChatTools
// so that file does not grow and the controls can be tested in isolation.

import { useState } from 'react';
import { api } from '../api/client';
import { useIntl } from 'react-intl';

export interface ObjectiveTask {
  description: string;
  completed: boolean;
  stale?: boolean;
}

export interface ObjectiveView {
  id: string;
  objective: string;
  isPrimary: boolean;
  checkFrequency: number;
  tasks: ObjectiveTask[];
  completedCount?: number;
  countableCount?: number;
  servedAmbition?: string | null;
  /** Set aside by the goal sync: still theirs, out of the prompt for now.
   *  Absent on an older desktop build. */
  dormant?: boolean;
  /** user | card | character | planner. Absent on an older desktop build. */
  origin?: string;
}

const TASK_COUNTS = [3, 4, 5, 6, 7, 8, 10];

function SetAsideTag({ dormant }: { dormant?: boolean }) {
  const intl = useIntl();
  if (!dormant) return null;
  return (
    <div
      className="obj-set-aside"
      title={intl.formatMessage({ id: 'objectivesSetAsideNowTooltip' })}
    >
      <span aria-hidden>🌙</span> {intl.formatMessage({ id: 'objectivesSetAsideTag' })}
    </div>
  );
}

function taskIsStale(task: ObjectiveTask) {
  return task.stale === true;
}

function taskIsCompleted(task: ObjectiveTask) {
  return task.completed && !taskIsStale(task);
}

function progressLabel(obj: ObjectiveView) {
  const done = obj.completedCount ?? obj.tasks.filter(taskIsCompleted).length;
  const countable = obj.countableCount ?? obj.tasks.filter((t) => !taskIsStale(t)).length;
  return `${done}/${countable}`;
}

function TaskRow({
  task,
  onToggle,
  onRemove,
}: {
  task: ObjectiveTask;
  onToggle: () => void;
  onRemove: () => void;
}) {
  const intl = useIntl();
  const stale = taskIsStale(task);
  const done = taskIsCompleted(task);
  return (
    <li>
      <label className="task-item">
        <input type="checkbox" checked={done} disabled={stale} onChange={onToggle} />
        <span className={stale ? 'stale' : done ? 'done' : ''}>
          {stale ? intl.formatMessage({ id: 'taskRowStaleDescription' }, { description: task.description }) : task.description}
        </span>
        <button className="icon-btn" title={intl.formatMessage({ id: 'objectivesTaskRemove' })} onClick={onRemove}>
          🗑
        </button>
      </label>
    </li>
  );
}

export function ObjectivesPanel({
  primary,
  secondary,
  checking,
  enabled,
  query,
  ownerId,
  apply,
  tally = '',
}: {
  primary: ObjectiveView | null;
  secondary: ObjectiveView[];
  checking: boolean;
  enabled: boolean;
  query: string;
  /** The member the snapshot's objectives belong to. A half-typed task or goal
   *  keeps this owner if the sidebar follows the speaker before Save. */
  ownerId?: string | null;
  apply: (p: Promise<unknown>) => void;
  /** "3 landed · 1 let go" — the character's own goals in this chat. */
  tally?: string;
}) {
  const intl = useIntl();
  const [goal, setGoal] = useState('');
  const [taskDraft, setTaskDraft] = useState('');
  const [nsfwTasks, setNsfwTasks] = useState(false);
  const [taskCount, setTaskCount] = useState(5);
  const [pinnedGoal, setPinnedGoal] = useState<{ id: string } | null>(null);
  const [pinnedTask, setPinnedTask] = useState<{ id: string; objectiveId: string } | null>(null);

  if (enabled === false) return null;

  const obj = primary;
  const q = query;
  const at = (owner: string | null | undefined) =>
    owner ? `?participant=${encodeURIComponent(owner)}` : q;
  const postObjective = (body: Record<string, unknown>, owner?: string | null) =>
    apply(api.post(`/api/chat/tools/objective${at(owner)}`, body));
  const postTask = (body: Record<string, unknown>, owner?: string | null) =>
    apply(api.post(`/api/chat/tools/task${at(owner)}`, body));

  const addManual = (id: string) => {
    const description = taskDraft.trim();
    if (!description) return;
    const target = pinnedTask ?? { id: ownerId ?? '', objectiveId: id };
    postTask({ action: 'add', id: target.objectiveId, description }, target.id);
    setTaskDraft('');
    setPinnedTask(null);
  };
  const setGoalNow = () => {
    const target = pinnedGoal ?? { id: ownerId ?? '' };
    postObjective({ action: 'set', goal }, target.id);
    setGoal('');
    setPinnedGoal(null);
  };

  return (
    <details className="tool-section" open={checking}>
      <summary>
        {intl.formatMessage({ id: 'objectivesLabel' })}{obj || secondary.length > 0 ? '' : ` (${intl.formatMessage({ id: 'objectivesEmptyTag' })})`}
        {checking && <span className="obj-checking-tag">{intl.formatMessage({ id: 'objCheckingTag' })}</span>}
      </summary>
      <div className="tool-body">
        {tally && <div className="obj-tally">{tally}</div>}
        {checking && (
          <div className="obj-checking">
            <span className="proc-spinner sm" aria-hidden /> {intl.formatMessage({ id: 'objCheckingCompletion' })}
          </div>
        )}
        {obj ? (
          <>
            <div className={`stat-line${obj.dormant ? ' obj-dormant' : ''}`}>
              <strong>{obj.objective}</strong>
            </div>
            {obj.servedAmbition?.trim() && (
              <div className="obj-ambition" title={intl.formatMessage({ id: 'ambitionStepToward' }, { text: obj.servedAmbition.trim() })}>
                🧭 {obj.servedAmbition.trim()}
              </div>
            )}
            <SetAsideTag dormant={obj.dormant} />
            {obj.tasks.length > 0 && (
              <ul className="task-list">
                {obj.tasks.map((task, i) => (
                  <TaskRow
                    key={i}
                    task={task}
                    onToggle={() => postTask({ action: 'toggle', id: obj.id, taskIndex: i })}
                    onRemove={() => postTask({ action: 'remove', id: obj.id, taskIndex: i })}
                  />
                ))}
              </ul>
            )}
            <label className="tool-toggle">
              <span>{intl.formatMessage({ id: 'nsfwTasksLabel' })}</span>
              <input
                type="checkbox"
                checked={nsfwTasks}
                onChange={(e) => setNsfwTasks(e.target.checked)}
              />
            </label>
            <div className="tool-row">
              <button
                disabled={checking}
                onClick={() =>
                  postObjective({
                    action: 'generate',
                    id: obj.id,
                    taskCount,
                    nsfw: nsfwTasks,
                  })
                }
              >
                {intl.formatMessage({ id: 'generateTasksButton' })}
              </button>
              <select
                aria-label={intl.formatMessage({ id: 'taskCountAria' })}
                value={taskCount}
                onChange={(e) => setTaskCount(Number(e.target.value))}
              >
                {TASK_COUNTS.map((n) => (
                  <option key={n} value={n}>
                    {n}
                  </option>
                ))}
              </select>
              <button onClick={() => postObjective({ action: 'clear', id: obj.id })}>{intl.formatMessage({ id: 'objectivesClearButton' })}</button>
            </div>
            <div className="tool-row">
              <input
                placeholder={intl.formatMessage({ id: 'addTaskManualPlaceholder' })}
                value={taskDraft}
                onChange={(e) => {
                  if (!taskDraft.trim() && e.target.value.trim()) {
                    setPinnedTask({ id: ownerId ?? '', objectiveId: obj.id });
                  }
                  setTaskDraft(e.target.value);
                }}
                onKeyDown={(e) => {
                  if (e.key === 'Enter') addManual(obj.id);
                }}
              />
              <button disabled={!taskDraft.trim()} onClick={() => addManual(obj.id)}>
                {intl.formatMessage({ id: 'objectivesAddButton' })}
              </button>
            </div>
          </>
        ) : (
          <div className="tool-row">
            <input
              placeholder={intl.formatMessage({ id: 'goalPlaceholder' })}
              value={goal}
              onChange={(e) => {
                if (!goal.trim() && e.target.value.trim()) {
                  setPinnedGoal({ id: ownerId ?? '' });
                }
                setGoal(e.target.value);
              }}
            />
            <button
              className="primary"
              disabled={!goal.trim()}
              onClick={setGoalNow}
            >
              {intl.formatMessage({ id: 'objectivesSetButton' })}
            </button>
          </div>
        )}
        {secondary.length > 0 && (
          <>
            <div className="muted small side-quest-label">{intl.formatMessage({ id: 'questSubLabel' })}</div>
            {secondary.map((sq) => {
              return (
                <div className={`side-quest${sq.dormant ? ' obj-dormant' : ''}`} key={sq.id}>
                  <div className="stat-line">
                    <strong>{sq.objective}</strong>
                    {sq.tasks.length > 0 && (
                      <span className="muted">{progressLabel(sq)}</span>
                    )}
                  </div>
                  {sq.servedAmbition?.trim() && (
                    <div className="obj-ambition" title={intl.formatMessage({ id: 'ambitionStepToward' }, { text: sq.servedAmbition.trim() })}>
                      🧭 {sq.servedAmbition.trim()}
                    </div>
                  )}
                  <SetAsideTag dormant={sq.dormant} />
                  {sq.tasks.length > 0 && (
                    <ul className="task-list">
                      {sq.tasks.map((task, i) => (
                        <TaskRow
                          key={i}
                          task={task}
                          onToggle={() => postTask({ action: 'toggle', id: sq.id, taskIndex: i })}
                          onRemove={() => postTask({ action: 'remove', id: sq.id, taskIndex: i })}
                        />
                      ))}
                    </ul>
                  )}
                  <div className="tool-row">
                    <button onClick={() => postObjective({ action: 'promote', id: sq.id })}>
                      {intl.formatMessage({ id: 'objectivesMakePrimary' })}
                    </button>
                    <button onClick={() => postObjective({ action: 'clear', id: sq.id })}>{intl.formatMessage({ id: 'objectivesClearButton' })}</button>
                  </div>
                </div>
              );
            })}
          </>
        )}
      </div>
    </details>
  );
}
