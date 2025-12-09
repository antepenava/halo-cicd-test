-- liquibase formatted sql
-- changeset HALODB:1764246576350 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_argus_icsr_transfer_log_table.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_argus_icsr_transfer_log_table.sql:null:b3d679b597ee7b12a412debb1e5bccc1ec2f2195:create

grant delete on halodb.vw_gom_e2br3_argus_icsr_transfer_log_table to halo;

grant insert on halodb.vw_gom_e2br3_argus_icsr_transfer_log_table to halo;

grant select on halodb.vw_gom_e2br3_argus_icsr_transfer_log_table to halo with grant option;

grant select on halodb.vw_gom_e2br3_argus_icsr_transfer_log_table to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_argus_icsr_transfer_log_table to halo;

