-- liquibase formatted sql
-- changeset HALODB:1764246588542 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_similar_variant.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_similar_variant.sql:null:7428c3f21b352658a25f4a10c68d11172de90f7e:create

grant delete on halodb.vw_lk_mir_similar_variant to halo;

grant insert on halodb.vw_lk_mir_similar_variant to halo;

grant select on halodb.vw_lk_mir_similar_variant to halo with grant option;

grant select on halodb.vw_lk_mir_similar_variant to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_similar_variant to halo;

