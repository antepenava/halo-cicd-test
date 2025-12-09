-- liquibase formatted sql
-- changeset HALODB:1764329215071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_participating_country_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_participating_country_delete_log_session_id.sql:null:cf5c4c356942390302c2230ceb35e898fe402986:create

create index halodb.idx_mir_psr_participating_country_delete_log_session_id on
    halodb.mir_psr_participating_country_delete_log (
        session_id
    );

