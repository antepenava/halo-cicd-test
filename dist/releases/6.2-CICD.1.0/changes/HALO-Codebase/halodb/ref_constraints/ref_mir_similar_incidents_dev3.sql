-- liquibase formatted sql
-- changeset HALODB:1764329635948 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_similar_incidents_dev3.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_similar_incidents_dev3.sql:null:07ab6a3530059c3cf4a6e8f65c5f066e4865bae2:create

alter table halodb.mir_similar_incidents
    add constraint ref_mir_similar_incidents_dev3
        foreign key ( mir_time_period_n2_sid_id )
            references halodb.mir_similar_incidents_period ( mir_similar_incidents_period_id )
        enable;

