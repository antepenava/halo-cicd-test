-- liquibase formatted sql
-- changeset HALODB:1764246600528 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_temp_icsr_rec_lvl_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_temp_icsr_rec_lvl_agg_rep_load.sql:null:1760fbb8cea3493cf5e3a38e97f07dfad236b816:create

grant delete on halodb.vw_temp_icsr_rec_lvl_agg_rep_load to halo;

grant insert on halodb.vw_temp_icsr_rec_lvl_agg_rep_load to halo;

grant select on halodb.vw_temp_icsr_rec_lvl_agg_rep_load to halo with grant option;

grant select on halodb.vw_temp_icsr_rec_lvl_agg_rep_load to interface_datamart with grant option;

grant update on halodb.vw_temp_icsr_rec_lvl_agg_rep_load to halo;

