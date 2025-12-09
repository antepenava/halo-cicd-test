-- liquibase formatted sql
-- changeset HALODB:1764246600654 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_term_level_x_collection.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_term_level_x_collection.sql:null:5adee978072e3024b831d50ffcca2178231c94da:create

grant delete on halodb.vw_term_level_x_collection to halo;

grant insert on halodb.vw_term_level_x_collection to halo;

grant select on halodb.vw_term_level_x_collection to halo with grant option;

grant select on halodb.vw_term_level_x_collection to interface_datamart with grant option;

grant update on halodb.vw_term_level_x_collection to halo;

