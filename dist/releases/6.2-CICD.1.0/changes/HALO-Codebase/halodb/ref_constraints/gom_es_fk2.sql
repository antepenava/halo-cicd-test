-- liquibase formatted sql
-- changeset HALODB:1764329631420 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_es_fk2.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_es_fk2.sql:null:cb46c6dbdf2216cae7bb170fe94be4344abac538:create

alter table halodb.gom_es
    add constraint gom_es_fk2
        foreign key ( wf_task_instance_id )
            references halodb.gom_wf_task_instance ( wf_task_instance_id )
                on delete cascade
        enable;

