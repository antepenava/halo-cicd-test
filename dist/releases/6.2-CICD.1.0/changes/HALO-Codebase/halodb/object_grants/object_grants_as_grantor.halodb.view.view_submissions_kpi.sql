-- liquibase formatted sql
-- changeset HALODB:1764246572618 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.view_submissions_kpi.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.view_submissions_kpi.sql:null:6d58a9c6be2a2dca969569511ddad95ea95241a0:create

grant delete on halodb.view_submissions_kpi to halo;

grant insert on halodb.view_submissions_kpi to halo;

grant select on halodb.view_submissions_kpi to halo;

grant select on halodb.view_submissions_kpi to interface_datamart with grant option;

grant update on halodb.view_submissions_kpi to halo;

