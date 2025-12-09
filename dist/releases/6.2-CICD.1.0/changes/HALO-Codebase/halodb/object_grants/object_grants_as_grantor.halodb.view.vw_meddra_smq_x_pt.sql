-- liquibase formatted sql
-- changeset HALODB:1764246592201 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_smq_x_pt.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_smq_x_pt.sql:null:dbb905ea154daed08eb34a5543b4037ff0245935:create

grant delete on halodb.vw_meddra_smq_x_pt to halo;

grant insert on halodb.vw_meddra_smq_x_pt to halo;

grant select on halodb.vw_meddra_smq_x_pt to halo with grant option;

grant select on halodb.vw_meddra_smq_x_pt to interface_datamart with grant option;

grant update on halodb.vw_meddra_smq_x_pt to halo;

