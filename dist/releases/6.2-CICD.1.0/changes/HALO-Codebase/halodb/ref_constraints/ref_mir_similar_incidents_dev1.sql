-- liquibase formatted sql
-- changeset HALODB:1764329635811 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_similar_incidents_dev1.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_similar_incidents_dev1.sql:null:055c63d9ea0f959a54f5bb2313f244f77d73640d:create

alter table halodb.mir_similar_incidents
    add constraint ref_mir_similar_incidents_dev1
        foreign key ( mir_time_period_sid_id )
            references halodb.mir_similar_incidents_period ( mir_similar_incidents_period_id )
        enable;

