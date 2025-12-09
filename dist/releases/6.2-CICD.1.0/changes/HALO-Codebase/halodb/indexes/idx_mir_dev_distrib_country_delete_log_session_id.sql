-- liquibase formatted sql
-- changeset HALODB:1764329204919 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_distrib_country_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_distrib_country_delete_log_session_id.sql:null:7512fffeca99fe783bb2f5d8c3f046f1f505d571:create

create index halodb.idx_mir_dev_distrib_country_delete_log_session_id on
    halodb.mir_dev_distrib_country_delete_log (
        session_id
    );

