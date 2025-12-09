-- liquibase formatted sql
-- changeset HALODB:1764246591405 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_seq_hierarchy.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_seq_hierarchy.sql:null:f9c17f790658ce1798f44f64a399649e74b49a98:create

grant delete on halodb.vw_meddra_seq_hierarchy to halo;

grant insert on halodb.vw_meddra_seq_hierarchy to halo;

grant select on halodb.vw_meddra_seq_hierarchy to halo with grant option;

grant select on halodb.vw_meddra_seq_hierarchy to interface_datamart with grant option;

grant update on halodb.vw_meddra_seq_hierarchy to halo;

