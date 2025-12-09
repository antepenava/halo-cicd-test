-- liquibase formatted sql
-- changeset HALODB:1764329633207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_schedule_instances_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_schedule_instances_fk.sql:null:947021ac9d1cb422e42afe68ed5f723db190dd3b:create

alter table halodb.gom_schedule_instances
    add constraint gom_schedule_instances_fk
        foreign key ( schedule_instance_task_inst_id )
            references halodb.gom_wf_task_instance ( wf_task_instance_id )
        enable;

