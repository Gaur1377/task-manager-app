from sqlalchemy.orm import Session
import models
import schemas


# ✅ Create Task
def create_task(db: Session, task: schemas.TaskCreate):
    # 🔍 Validate blocked_by task exists (if provided)
    if task.blocked_by:
        parent_task = db.query(models.Task).filter(models.Task.id == task.blocked_by).first()
        if not parent_task:
            raise Exception("Blocked task not found")

    db_task = models.Task(
        title=task.title,
        description=task.description,
        due_date=task.due_date,
        status=task.status,
        blocked_by=task.blocked_by
    )

    db.add(db_task)
    db.commit()
    db.refresh(db_task)
    return db_task


# ✅ Get All Tasks
def get_tasks(db: Session):
    return db.query(models.Task).all()


# ✅ Get Single Task
def get_task(db: Session, task_id: int):
    return db.query(models.Task).filter(models.Task.id == task_id).first()


# ✅ Update Task
def update_task(db: Session, task_id: int, updated_task: schemas.TaskCreate):
    task = db.query(models.Task).filter(models.Task.id == task_id).first()

    if not task:
        return None

    # 🔍 Validate blocked_by exists
    if updated_task.blocked_by:
        parent_task = db.query(models.Task).filter(models.Task.id == updated_task.blocked_by).first()
        if not parent_task:
            raise Exception("Blocked task not found")

        # 🚫 Prevent self-dependency
        if updated_task.blocked_by == task_id:
            raise Exception("Task cannot block itself")

    # 🚫 Dependency Rule:
    # Cannot mark task as DONE if blocked task is not DONE
    if updated_task.status == "Done" and updated_task.blocked_by:
        parent_task = db.query(models.Task).filter(models.Task.id == updated_task.blocked_by).first()
        if parent_task and parent_task.status != "Done":
            raise Exception("Cannot complete task until dependent task is DONE")

    # ✏️ Update fields
    task.title = updated_task.title
    task.description = updated_task.description
    task.due_date = updated_task.due_date
    task.status = updated_task.status
    task.blocked_by = updated_task.blocked_by

    db.commit()
    db.refresh(task)
    return task


# ✅ Delete Task
def delete_task(db: Session, task_id: int):
    task = db.query(models.Task).filter(models.Task.id == task_id).first()

    if not task:
        return False

    db.delete(task)
    db.commit()
    return True