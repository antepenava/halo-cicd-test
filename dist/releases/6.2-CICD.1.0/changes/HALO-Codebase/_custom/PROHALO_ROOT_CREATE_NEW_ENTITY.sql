-- liquibase formatted sql
-- changeset  SqlCl:1764185394211 stripComments:false logicalFilePath:HALO-Codebase\_custom\PROHALO_ROOT_CREATE_NEW_ENTITY.sql
-- sqlcl_snapshot dist\releases\next\changes\HALO-Codebase\_custom\PROHALO_ROOT_CREATE_NEW_ENTITY.sql:null:null:custom

alter session set current_schema = halodb;

BEGIN
	PROHALO_ROOT.CREATE_NEW_ENTITY (
		p_entity_name          => 'Base Config',
		p_entity_id            => 1,
		p_ent_root_org_name    => 'Base Config Root',
		p_ent_admin_name       => 'ADMINBASECONFIG',
		p_ent_admin_fullname   => 'Base Config Admin',
		p_ent_admin_email      => '',
		p_ent_admin_pw         => 'W3lc0m3123!*');
END;
/

BEGIN
	PROHALO_ROOT.CREATE_NEW_ENTITY (
		p_entity_name          => 'Insife Test',
		p_entity_id            => 2,
		p_ent_root_org_name    => 'Insife Test Root',
		p_ent_admin_name       => 'ADMININSIFETEST',
		p_ent_admin_fullname   => 'Insife Test Admin',
		p_ent_admin_email      => '',
		p_ent_admin_pw         => 'W3lc0m3123!*');
END;
/