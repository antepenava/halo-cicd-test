-- liquibase formatted sql
-- changeset HALODB:1764246592424 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_soc_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_soc_term_delete_log.sql:null:557e1964dccb8c29e1d0d14ea58e87941f890d6c:create

grant delete on halodb.vw_meddra_soc_term_delete_log to halo;

grant insert on halodb.vw_meddra_soc_term_delete_log to halo;

grant select on halodb.vw_meddra_soc_term_delete_log to halo with grant option;

grant select on halodb.vw_meddra_soc_term_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_soc_term_delete_log to halo;

