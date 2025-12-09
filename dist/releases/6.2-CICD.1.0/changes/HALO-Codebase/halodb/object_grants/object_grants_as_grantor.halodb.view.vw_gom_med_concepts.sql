-- liquibase formatted sql
-- changeset HALODB:1764246580953 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_med_concepts.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_med_concepts.sql:null:07add92112e0e94779f3718aedf857f3623cd8ec:create

grant delete on halodb.vw_gom_med_concepts to halo;

grant insert on halodb.vw_gom_med_concepts to halo;

grant select on halodb.vw_gom_med_concepts to halo with grant option;

grant select on halodb.vw_gom_med_concepts to interface_datamart with grant option;

grant update on halodb.vw_gom_med_concepts to halo;

