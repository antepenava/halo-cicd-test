-- liquibase formatted sql
-- changeset HALODB:1764246592378 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_soc_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_soc_term.sql:null:7a64fe721711992ad69068fa8a79eb9f81a5aa13:create

grant delete on halodb.vw_meddra_soc_term to halo;

grant insert on halodb.vw_meddra_soc_term to halo;

grant select on halodb.vw_meddra_soc_term to halo with grant option;

grant select on halodb.vw_meddra_soc_term to interface_datamart with grant option;

grant update on halodb.vw_meddra_soc_term to halo;

