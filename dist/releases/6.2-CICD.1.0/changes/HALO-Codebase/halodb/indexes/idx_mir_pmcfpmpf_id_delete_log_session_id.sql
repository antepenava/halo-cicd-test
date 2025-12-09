-- liquibase formatted sql
-- changeset HALODB:1764329213995 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_pmcfpmpf_id_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_pmcfpmpf_id_delete_log_session_id.sql:null:2ca898623bb4d4530453e32397bb35071d715778:create

create index halodb.idx_mir_pmcfpmpf_id_delete_log_session_id on
    halodb.mir_pmcfpmpf_id_delete_log (
        session_id
    );

