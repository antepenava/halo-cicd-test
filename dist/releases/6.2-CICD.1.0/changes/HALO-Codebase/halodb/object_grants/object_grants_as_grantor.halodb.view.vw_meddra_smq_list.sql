-- liquibase formatted sql
-- changeset HALODB:1764246592022 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_smq_list.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_smq_list.sql:null:b5598866c539976dad2e62cbbb2ff955db34289d:create

grant delete on halodb.vw_meddra_smq_list to halo;

grant insert on halodb.vw_meddra_smq_list to halo;

grant select on halodb.vw_meddra_smq_list to halo with grant option;

grant select on halodb.vw_meddra_smq_list to interface_datamart with grant option;

grant update on halodb.vw_meddra_smq_list to halo;

