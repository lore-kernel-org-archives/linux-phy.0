Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A60606A336
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 19:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ABc7+x46;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=JI02V/zw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HNbsMcafsAvJo9J7rFJDWi0jHXEOjyhZn5h5tABfRsA=; b=ABc7+x46Ffm4ZjSOakormV8ong
	9GTL1v0/irQ3aD+aGIip8RrPtLTjCoLRL8b3Qpg8vzjTYSQRKVn+ApJJDXI8zmwgdEZCbT6qebmG8
	+uiZff1MOow2wbLbzALg1FrPCfznRl9pXJi/Iw4j6kvqd5natcbZ3IfEbEOGLO1KTj7ZHRMRmuTi9
	2uMyK9xAOzRWj4K3xS8KDhhwZUF1gcwGrpCo7SFdUzISFGOkN63xGePnzheeHz3jLQ7XjSM6Wskq0
	bdGYFFOytfPQx0BWw0CuxpOhjO6Wjp9hH0hS5zfE+/9sg2qwfu3w4BwBEQQWrtWIv25D6v5iUaZxh
	evb1XDDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezyt-00000005Gna-0R4p;
	Sat, 19 Dec 2026 19:20:35 +0000
Received: from mout-p-202.mailbox.org ([2001:67c:2050:0:465::202])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezyo-00000005Glc-0BQM
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 19:20:31 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jsDrB3slRzMkyp;
	Sat, 19 Dec 2026 20:20:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797708026;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YHhJnoO8IyeqxS+f4+8MX7+7fjC0YXbX2yOjTm9M69I=;
	b=JI02V/zw2bEwdZVWpuTLo7PdlRWAiEPI34psFNX36j1wUMG4oe2Lpg+7NtQ8Un8pa9Wg7z
	qVP3b5+T4hAQvG9HzfQZoVDIYG+Sn90UXH/9xWapArQ+upzZxmjPwNr9CBBg+OQ4JpHvw6
	3+QHDdjE5ApoFE+izuvFjcyW9+S2IYiG/MhAhfV/JAg+5pvlXcmaggenQ6Qsi5W8vTH2n+
	bAYDpFjwmIoli+pzCJ8mrUdB+l97Pto342GgqegIFSYqDmiT37lSe29bG2Cyo53rd9OewQ
	yKAbr7bieqiJn3dzPFh5Rf8J60Dj7FAyobcsMRvoZky/qK+O+ENme/huJGzNFQ==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-phy@lists.infradead.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Hai Pham <hai.pham.ud@renesas.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Phong Hoang <phong.hoang.wz@renesas.com>,
	Rob Herring <robh@kernel.org>,
	Tam Nguyen <tam.nguyen.xa@renesas.com>,
	Thanh Quan <thanh.quan.xn@renesas.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Vinh Nguyen <vinh.nguyen.xz@renesas.com>,
	Vinod Koul <vkoul@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v6 3/3] phy: renesas: rcar-gen5-mpphy: Document how to obtain firmware
Date: Sat, 19 Dec 2026 20:19:28 +0100
Message-ID: <20261219192003.84129-4-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
References: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 9de893ca5bf7b781aec
X-MBO-RS-META: feoapbanrfauusnf786cx4wf1mhj3ify
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_112030_228857_BE3AF5C8 
X-CRM114-Status: GOOD (  16.03  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Renesas R-Car X5H (r8a78000) contains a Multi-Protocol PHY, which requires
firmware to be downloaded into it. Add documentation on how to obtain the
firmware in correct format.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Hai Pham <hai.pham.ud@renesas.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Phong Hoang <phong.hoang.wz@renesas.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Tam Nguyen <tam.nguyen.xa@renesas.com>
Cc: Thanh Quan <thanh.quan.xn@renesas.com>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: Vinh Nguyen <vinh.nguyen.xz@renesas.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: linux-renesas-soc@vger.kernel.org
---
V2: New patch
V3: Move documentation from Documentation/phy/ to Documentation/driver-api/phy/
V4: No change
V5: No change
V6: No change
---
 Documentation/driver-api/phy/index.rst        |  1 +
 .../phy/renesas-rcar-gen5-mpphy-firmware.rst  | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst

diff --git a/Documentation/driver-api/phy/index.rst b/Documentation/driver-api/phy/index.rst
index 579cfe3b7b82f..c53e7eee3bbc5 100644
--- a/Documentation/driver-api/phy/index.rst
+++ b/Documentation/driver-api/phy/index.rst
@@ -7,4 +7,5 @@ Generic PHY Framework
 .. toctree::
 
    phy
+   renesas-rcar-gen5-mpphy-firmware
    samsung-usb2
diff --git a/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst b/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst
new file mode 100644
index 0000000000000..ce2fba03de0da
--- /dev/null
+++ b/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst
@@ -0,0 +1,33 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================================================
+Firmware of Multi-Protocol PHY for Renesas R-Car X5H
+====================================================
+
+Renesas R-Car X5H (r8a78000) has a Multi-Protocol PHY, requiring a specific
+firmware download during startup.
+
+However, Renesas currently cannot distribute the firmware free of charge.
+
+The firmware file "MPPHY_fw_offsetaddr_data_ver4p01a_patch0a.xlsx" (note that
+the file name might be different between different datasheet revisions) can be
+found in the datasheet encoded as spreadsheet, and as such, the file's content
+must be converted back to binary form. This can be achieved using the following
+example script:
+
+.. code-block:: sh
+
+	$ libreoffice --headless --convert-to csv MPPHY_fw_offsetaddr_data_ver4p01a_patch0a.xlsx
+	$ tail -n +3 MPPHY_fw_offsetaddr_data_ver4p01a_patch0a.csv | cut -d "," -f 3 | \
+		sed 's@0x\(..\)\(..\)@0x\2\1@' | xxd -r -p > rcar_gen5_mp_phy.bin
+
+Once the text content has been converted into a binary firmware file, verify
+its checksum as follows:
+
+.. code-block:: sh
+
+	$ sha256sum rcar_gen5_mp_phy.bin
+	d9352ba55f095b7f5adaa3f2bce93f5c58eee310b0faf39c290cb5885e1aa7b8  rcar_gen5_mp_phy.bin
+
+The resulting binary file called "rcar_gen5_mp_phy.bin" should be placed in
+the "/lib/firmware" directory before the driver runs.
-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
