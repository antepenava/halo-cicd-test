-- liquibase formatted sql
-- changeset HALODB:1764329636009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_similar_incidents_dev4.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_similar_incidents_dev4.sql:null:c33ca60424d098c87cdd5c0e3f01793c15011fcf:create

alter table halodb.mir_similar_incidents
    add constraint ref_mir_similar_incidents_dev4
        foreign key ( mir_time_period_n3_sid_id )
            references halodb.mir_similar_incidents_period ( mir_similar_incidents_period_id )
        enable;

