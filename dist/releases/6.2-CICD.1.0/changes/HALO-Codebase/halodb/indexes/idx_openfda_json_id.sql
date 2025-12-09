-- liquibase formatted sql
-- changeset HALODB:1764329248858 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_openfda_json_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_openfda_json_id.sql:null:0caf48ef2c3c03d30de12d159de8ff12ddb2e414:create

create unique index halodb.idx_openfda_json_id on
    halodb.openfda_json (
        id
    );

