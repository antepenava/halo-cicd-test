-- liquibase formatted sql
-- changeset HALODB:1764246590748 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_hlgt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_hlgt_pref_term.sql:null:32a022157b5b4688f0e16ffc249200f3cb266a98:create

grant delete on halodb.vw_meddra_hlgt_pref_term to halo;

grant insert on halodb.vw_meddra_hlgt_pref_term to halo;

grant select on halodb.vw_meddra_hlgt_pref_term to halo with grant option;

grant select on halodb.vw_meddra_hlgt_pref_term to interface_datamart with grant option;

grant update on halodb.vw_meddra_hlgt_pref_term to halo;

