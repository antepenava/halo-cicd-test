-- liquibase formatted sql
-- changeset HALODB:1764329633320 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_user_user_manager_id_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_user_user_manager_id_fk.sql:null:2d92db2c1f3d77950472ba610113e733edfdc71c:create

alter table halodb.gom_users
    add constraint gom_user_user_manager_id_fk
        foreign key ( user_manager_id )
            references halodb.gom_users ( user_id )
        enable;

