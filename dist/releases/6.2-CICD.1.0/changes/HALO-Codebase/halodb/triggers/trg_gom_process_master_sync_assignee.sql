-- liquibase formatted sql
-- changeset HALODB:1764329811114 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_sync_assignee.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_sync_assignee.sql:null:200753f304e42f6e4d18479c6e563d7cc5900a06:create

create or replace editionable trigger halodb.trg_gom_process_master_sync_assignee after
    insert or update or delete on halodb.gom_process_master
    for each row
declare
    v_count number;
begin
    if
        inserting
        and :new.master_user_id is not null
    then
        insert into gom_process_master_x_assignee (
            gxa_master_user_id,
            gxa_master_id,
            gxa_revision,
            assignment_type_id,
            entity_id
        ) values ( :new.master_user_id,
                   :new.master_id,
                   :new.revision,
                   1,
                   :new.entity_id );

    elsif
        updating
        and nvl(:old.master_user_id,
                'nouser') <> nvl(:new.master_user_id,
                                 'nouser')
    then
        if :old.master_user_id is not null then
            delete from gom_process_master_x_assignee
            where
                    gxa_master_id = :old.master_id
                and gxa_revision = :old.revision
                and gxa_master_user_id = :old.master_user_id;

        end if;

        if :new.master_user_id is not null then
            select
                count(1)
            into v_count
            from
                gom_process_master_x_assignee
            where
                    gxa_master_id = :new.master_id
                and gxa_revision = :new.revision
                and gxa_master_user_id = :new.master_user_id;

            if v_count = 0 then
                insert into gom_process_master_x_assignee (
                    gxa_master_user_id,
                    gxa_master_id,
                    gxa_revision,
                    assignment_type_id,
                    entity_id
                ) values ( :new.master_user_id,
                           :new.master_id,
                           :new.revision,
                           1,
                           :new.entity_id );

            else
                update gom_process_master_x_assignee
                set
                    assignment_type_id = 1
                where
                        gxa_master_id = :new.master_id
                    and gxa_revision = :new.revision
                    and gxa_master_user_id = :new.master_user_id;

            end if;

        end if;

    elsif deleting then
        delete from gom_process_master_x_assignee
        where
                gxa_master_id = :old.master_id
            and gxa_revision = :old.revision;

    end if;
end;
/

alter trigger halodb.trg_gom_process_master_sync_assignee enable;

