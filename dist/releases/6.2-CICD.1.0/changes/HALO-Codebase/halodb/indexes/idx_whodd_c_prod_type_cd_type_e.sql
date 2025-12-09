-- liquibase formatted sql
-- changeset HALODB:1764329274420 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_type_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_type_cd_type_e.sql:null:22fff084c42bc65a7bd4472fa0aecbb82c238ec2:create

create index halodb.idx_whodd_c_prod_type_cd_type_e on
    halodb.whodd_c_prod_type_cd (
        cd_type,
        entity_id
    );

