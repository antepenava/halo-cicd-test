-- liquibase formatted sql
-- changeset HALODB:1764329132004 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_master_action_mr.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_master_action_mr.sql:null:386409d1c9039b951999f672ad7b10ec86864019:create

create index halodb.idx_gom_master_action_mr on
    halodb.gom_master_action (
        master_id
    );

