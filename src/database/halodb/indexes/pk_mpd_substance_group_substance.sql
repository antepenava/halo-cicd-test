create unique index halodb.pk_mpd_substance_group_substance on
    halodb.mpd_substance_group_substance (
        mpd_substance_group_substance_id
    );


-- sqlcl_snapshot {"hash":"aee5d5e9cf06519c0059aadaa7c31794b82a01f8","type":"INDEX","name":"PK_MPD_SUBSTANCE_GROUP_SUBSTANCE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>PK_MPD_SUBSTANCE_GROUP_SUBSTANCE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_GROUP_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_GROUP_SUBSTANCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}