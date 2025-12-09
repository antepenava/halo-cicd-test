-- liquibase formatted sql
-- changeset HALODB:1764246593325 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_dev_nb_id_num.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_dev_nb_id_num.sql:null:a5d83b5d5a63fff38e4e58130a9e73048edb6214:create

grant delete on halodb.vw_mir_dev_nb_id_num to halo;

grant insert on halodb.vw_mir_dev_nb_id_num to halo;

grant select on halodb.vw_mir_dev_nb_id_num to halo with grant option;

grant select on halodb.vw_mir_dev_nb_id_num to interface_datamart with grant option;

grant update on halodb.vw_mir_dev_nb_id_num to halo;

