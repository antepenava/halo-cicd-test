-- liquibase formatted sql
-- changeset HALODB:1764246599269 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mt_view_submissions.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mt_view_submissions.sql:null:ac3fb01efeeb088dac0218ec2ef30e25791761d1:create

grant delete on halodb.vw_mt_view_submissions to halo;

grant insert on halodb.vw_mt_view_submissions to halo;

grant select on halodb.vw_mt_view_submissions to halo with grant option;

grant select on halodb.vw_mt_view_submissions to interface_datamart with grant option;

grant update on halodb.vw_mt_view_submissions to halo;

