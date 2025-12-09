-- liquibase formatted sql
-- changeset HALODB:1764246599917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_sdb_icsr_data.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_sdb_icsr_data.sql:null:6c0f733636135b0b49fb9c61e413551509a29737:create

grant delete on halodb.vw_sdb_icsr_data to halo;

grant insert on halodb.vw_sdb_icsr_data to halo;

grant select on halodb.vw_sdb_icsr_data to halo with grant option;

grant select on halodb.vw_sdb_icsr_data to interface_datamart with grant option;

grant update on halodb.vw_sdb_icsr_data to halo;

