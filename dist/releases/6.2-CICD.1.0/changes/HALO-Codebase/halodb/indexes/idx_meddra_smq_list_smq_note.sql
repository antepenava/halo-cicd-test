-- liquibase formatted sql
-- changeset HALODB:1764329197218 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_note.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_note.sql:null:39a1ab62dfaccf776ce91183102fcd8188be7448:create

create index halodb.idx_meddra_smq_list_smq_note on
    halodb.meddra_smq_list (
        smq_note
    );

