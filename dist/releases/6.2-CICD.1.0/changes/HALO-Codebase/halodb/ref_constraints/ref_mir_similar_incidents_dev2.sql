-- liquibase formatted sql
-- changeset HALODB:1764329635878 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_similar_incidents_dev2.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_similar_incidents_dev2.sql:null:370b631d5a69a583dfefaea711fcb9bd19a844aa:create

alter table halodb.mir_similar_incidents
    add constraint ref_mir_similar_incidents_dev2
        foreign key ( mir_time_period_n1_sid_id )
            references halodb.mir_similar_incidents_period ( mir_similar_incidents_period_id )
        enable;

