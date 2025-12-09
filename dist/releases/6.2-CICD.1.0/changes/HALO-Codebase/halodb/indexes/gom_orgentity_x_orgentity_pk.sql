-- liquibase formatted sql
-- changeset HALODB:1764329097190 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_orgentity_x_orgentity_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_orgentity_x_orgentity_pk.sql:null:c454131af3e93f3df21966d9c4d5e76498b6892c:create

create unique index halodb.gom_orgentity_x_orgentity_pk on
    halodb.gom_orgentity_x_orgentity (
        oxo_id
    );

