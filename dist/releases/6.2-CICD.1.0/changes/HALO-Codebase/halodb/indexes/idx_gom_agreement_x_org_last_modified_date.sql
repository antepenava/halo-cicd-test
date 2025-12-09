-- liquibase formatted sql
-- changeset HALODB:1764329108145 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreement_x_org_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreement_x_org_last_modified_date.sql:null:16f4d3a5ce33d716c1e4b5f99470b783bfc4ed31:create

create index halodb.idx_gom_agreement_x_org_last_modified_date on
    halodb.gom_agreement_x_org (
        last_modified_date
    );

