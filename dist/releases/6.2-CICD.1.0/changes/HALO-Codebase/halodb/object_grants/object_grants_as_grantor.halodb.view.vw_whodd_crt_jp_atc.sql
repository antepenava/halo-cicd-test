-- liquibase formatted sql
-- changeset HALODB:1764246603235 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_atc.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_atc.sql:null:187349467bc749f60541369fe8bdeb36b01615f2:create

grant delete on halodb.vw_whodd_crt_jp_atc to halo;

grant insert on halodb.vw_whodd_crt_jp_atc to halo;

grant select on halodb.vw_whodd_crt_jp_atc to halo with grant option;

grant select on halodb.vw_whodd_crt_jp_atc to interface_datamart with grant option;

grant update on halodb.vw_whodd_crt_jp_atc to halo;

