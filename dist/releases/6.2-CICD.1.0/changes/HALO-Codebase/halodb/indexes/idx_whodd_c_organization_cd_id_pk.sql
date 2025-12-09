-- liquibase formatted sql
-- changeset HALODB:1764329271798 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_organization_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_organization_cd_id_pk.sql:null:1fd939e7be6617b129cf3a2772b30c28f88613f2:create

create unique index halodb.idx_whodd_c_organization_cd_id_pk on
    halodb.whodd_c_organization_cd (
        whodd_c_organization_cd_id
    );

