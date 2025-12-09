create index halodb.idx_mpd_pi_upp_nvl_pnvd_pnv on
    halodb.mpd_pi ( upper(nvl(product_name_variation_display, product_name_variation)) );


-- sqlcl_snapshot {"hash":"f20a7cff972d61eb42431c59e0c3ac4023df0339","type":"INDEX","name":"IDX_MPD_PI_UPP_NVL_PNVD_PNV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_UPP_NVL_PNVD_PNV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(NVL(\"PRODUCT_NAME_VARIATION_DISPLAY\",\"PRODUCT_NAME_VARIATION\"))</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}