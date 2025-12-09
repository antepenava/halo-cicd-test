-- liquibase formatted sql
-- changeset HALODB:1764329633545 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_wf_task_notifications_con.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_wf_task_notifications_con.sql:null:144ea7895400e36b280a14f121a1b6d5d3a85022:create

alter table halodb.gom_wf_task_notifications
    add constraint gom_wf_task_notifications_con
        foreign key ( usergroup_id )
            references halodb.gom_usergroups ( usergroup_id )
        disable;

