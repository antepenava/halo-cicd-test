-- liquibase formatted sql
-- changeset HALODB:1764246589302 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_product_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_product_type.sql:null:176d7c36b5563610d14cdb4269487f7c08b5c401:create

grant delete on halodb.vw_lk_mpd_product_type to halo;

grant insert on halodb.vw_lk_mpd_product_type to halo;

grant select on halodb.vw_lk_mpd_product_type to halo with grant option;

grant select on halodb.vw_lk_mpd_product_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_product_type to halo;

