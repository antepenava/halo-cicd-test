-- liquibase formatted sql
-- changeset HALODB:1764329633145 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_schedule_instances_con.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_schedule_instances_con.sql:null:b4b850c133a62920a96751835d04a6742d045ec6:create

alter table halodb.gom_schedule_instances
    add constraint gom_schedule_instances_con
        foreign key ( schedule_id )
            references halodb.gom_schedule ( schedule_id )
                on delete cascade
        enable;

