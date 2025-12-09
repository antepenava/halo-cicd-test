-- liquibase formatted sql
-- changeset HALODB:1764329249506 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_approval_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_approval_last_modified_date.sql:null:70d4721039304b553116488c4f2095c98826cb45:create

create index halodb.idx_psr_approval_last_modified_date on
    halodb.psr_approval (
        last_modified_date
    );

