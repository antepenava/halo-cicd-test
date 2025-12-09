-- liquibase formatted sql
-- changeset HALODB:1764329098954 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_user_other_organizations_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_user_other_organizations_pk.sql:null:a7c67176fbf0ae4bced6aa703e82cbe5a923ea96:create

create unique index halodb.gom_user_other_organizations_pk on
    halodb.gom_user_other_organizations (
        id
    );

