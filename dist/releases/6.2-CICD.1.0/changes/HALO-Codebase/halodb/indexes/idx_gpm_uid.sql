-- liquibase formatted sql
-- changeset HALODB:1764329151260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_uid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_uid.sql:null:bd1f01ee7718e9171eec847a6e335d02d2bf0d9b:create

create index halodb.idx_gpm_uid on
    halodb.gom_process_master (
        master_user_id
    );

