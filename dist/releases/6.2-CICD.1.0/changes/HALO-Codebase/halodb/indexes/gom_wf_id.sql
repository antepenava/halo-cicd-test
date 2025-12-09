-- liquibase formatted sql
-- changeset HALODB:1764329099214 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_id.sql:null:6b19065365af99556864ca14e5691a4b678621b9:create

create index halodb.gom_wf_id on
    halodb.gom_wf (
        wf_id
    );

