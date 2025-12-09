-- liquibase formatted sql
-- changeset HALO:1764329056570 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_investigator_sites_investigators.sql
-- sqlcl_snapshot src/database/halo/views/view_investigator_sites_investigators.sql:null:fe87654f37b3ff99109c90661137dc4646f7197a:create

create or replace force editionable view halo.view_investigator_sites_investigators (
    site_id,
    revision,
    current_revision,
    site,
    investigator
) as
    select
        master_id     site_id,
        revision,
        current_revision,
        master_title  site,
        user_login_id investigator
    from
        gom_process_master
        left join gom_users on user_orgentity = master_id
                               and nvl(gom_users.deleted, 0) = 0
    where
            master_type = gom_get_common_profile_value('Investigator sites', 'Master type ID')
        and nvl(master_deactivated, 0) = 0;

