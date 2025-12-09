-- liquibase formatted sql
-- changeset HALODB:1764329762241 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_sync_study_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_sync_study_special.sql:null:ee57a5e167480f7fafa5c944e2c8e28682c1ba45:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_sync_study_special before
    insert or update or delete on halodb.gom_e2br3_c
    for each row
declare
    record_version number;
    study_id       number;
    master_type_id number;
begin 
/* Special logic to sync. record level study with the E2B study */
    begin
        select
            study_id
        into study_id
        from
            halo.view_studies
        where
            upper(study) = upper(:new.c_5_3);

        update gom_process_master
        set
            master_study_id = study_id
        where
                master_id = :new.master_id
            and revision = :new.revision;

    exception
        when others then
            begin
                update gom_process_master
                set
                    master_study_id = null
                where
                        master_id = :new.master_id
                    and revision = :new.revision;

            end;
    end; 
/* End special logic to sync. record level type with the E2B type */
end;
/

alter trigger halodb.trg_gom_e2br3_c_sync_study_special enable;

