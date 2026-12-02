Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2539606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 14:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=At/1sv2k;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n0kZ+dV/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OdGSHq3DK9V1wStML+o/QBaBI5lxyRJQa5LzEx3p4Lk=; b=At/1sv2kEKZHvjVdnktUZtuR4H
	JHk69pzq81qdgUw71+54wXQxpgzqB4v65VrByzIoa1mN8rd++MWZ5XrOebUzqjyat+4H1FskG6e/2
	cbAQZfbnVjMS2oRecnznGdtZ4zsoUs9zKhX3A+aGYbfUdYv7FKJrII5bUJXozexb4JeXLHXRPK/KZ
	+QwVZZLUpH8iifGpXW+jIzB8v/xu9axM8c+GIC9Kq2XVQsO3uUpoaAvWH48cpaf7TK0muVEjJkxEW
	IKOvD+xek7URF/dfJgDD1Ms52QUEftKM2z8cAhpcGcTEQxShQIjog7PIM4+/HuO/cjdpCy3RnaCch
	C5oXHudw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlhu-0000000Boa9-2I5V;
	Wed, 02 Dec 2026 14:53:18 +0000
Received: from mail-westus2azlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c005::5] helo=CO1PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlhr-0000000BoZQ-25AG
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 14:53:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=skfusVr4DNGNmyN07tiLzWJ8vbU288UO15CR5OnM5bPaMduVtTDTNq9b1zPiEyxqbnRodjfyuYKfW+VFUbTYpsSDFCmJ0tsLrnUaSNyTQv2jRXgfZ9E/QJGNvjdH/UD8/uZlbRg/lZ86WF9g7sDeR5zI1CzY4A7cFNnivwW2Ff8iihwTc6Iz6jFbVt0Qw+pIGWqf2PivIGPFVXUAy8k3/sHK2PJBH4eG4Yuy4JnxjrgYYld5Zof6+jpSArdLZF2PQ749PWgw5L1Jq0M70VsAnUzUep2pSiPxZVCp3pXvPD0lw65R5Cz+0Q+feJAa3Eh7HhSZIvE2OPAxlZNaiVhdKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YrgRtf9nyrljao80bQFSGGyUCylZiug3iZTRXiyiejs=;
 b=PumzwvPI3NzRnAGRk6hbj90I4K+V0tjHKyXcSRmgSGaODI4gV+zoIychlQu2rvFzlsoDKG36/Rap88L6Rv7Ki1zanUkq4BEtscFvqJmYBJsP77dei9l6hxZHzxKKE4AZ+p9gdC30/KqPRsrGm2IUvsPmKepVWIkqKT9NWb9erYW00ymJIglXLbK19mWH2Q++V40XyjX4LQxSZVJRZ3BLCpwWHF8AqKHhrJgeu44/zLZ7YwyWsCYGcRoxmwRsCm+3Xy14HUJ8VoQpXQ+Ibn4mpqfVKnga1kDK53OFeh0dR7T+uw13nrJipvmf2nRJVH/Rl0O16ruczjruRoGQBn2T0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YrgRtf9nyrljao80bQFSGGyUCylZiug3iZTRXiyiejs=;
 b=n0kZ+dV/W/aHlCPnYsPO7AiIwDPYyVvYC/3l4SKuIB3r0Dy9zDiCa7VKts0joAyhXYQARDpaAX6oRBWVrMqKkZPLhevFiSPFYkemlGtPZin9ZS+TdePc1hwubF7Ugk/QY7EqeN8nLyWHXown8cFc7qYSjiRZCQaAW3j0LjPU2HiH/0Rjbc7UsmVUWeUwalg7z6ujeHbARy7szvVfqtbLCe8tuXZ5bDkaEPolFJK0oqMS01wZ3EA9GCZ5cEkDXTfM+q4hrUAeORa2JbEjJY4LtTNQS53Ghiaby2pA9phruYKqXSmUV+S5YYSldQP3NUw9YYDdicAjZU9MPrcMRdNrIA==
Received: from BLAPR03CA0029.namprd03.prod.outlook.com (2603:10b6:208:32b::34)
 by CH3PR12MB9283.namprd12.prod.outlook.com (2603:10b6:610:1cd::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:53:05 +0000
Received: from BN6PEPF00000076.namprd03.prod.outlook.com
 (2603:10b6:208:32b:cafe::4a) by BLAPR03CA0029.outlook.office365.com
 (2603:10b6:208:32b::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 14:53:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN6PEPF00000076.mail.protection.outlook.com (10.167.248.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:53:02 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:52:41 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:52:39 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Wed, 2 Dec 2026 14:52:17 +0000
Subject: [PATCH v2 1/2] soc/tegra: fuse: Add USB fuse calibration registers
 for Tegra264
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261202-tegra-phy-tegra264-v2-1-2ef15ed73f2c@nvidia.com>
References: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
In-Reply-To: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
To: Thierry Reding <thierry.reding@kernel.org>, JC Kuo <jckuo@nvidia.com>,
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
CC: <linux-tegra@vger.kernel.org>, <linux-phy@lists.infradead.org>, Jon Hunter
	<jonathanh@nvidia.com>, Wayne Chang <waynec@nvidia.com>
X-Mailer: b4 0.16.1-dev
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000076:EE_|CH3PR12MB9283:EE_
X-MS-Office365-Filtering-Correlation-Id: cff41f44-6c7d-4090-a3f5-08df5083f742
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|22082099003|18002099003|10067099003|260925021311599003|56012099006|260925021911599003|260925022911599003|261102123227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: JuZBeHQLBDZ27Ez2DQRwxVkxx0XYHaAXmYotsubqZNHf2HdSsS/fSJP9mq7EnWIYX1SXe7BUYJDIxLhXDXkPjWWPlhCfOaSRNwdS7S4F4mDwV9HsMvgDq4F42rT16USsGpkkHmSd5XNzPO82zAkDQpgdwBph5Wez1M3TB2tfrhGXxv1tY/CWXn/oYPad//xMOFBPVU0Sco5xGQZ6N47FYbRj6ulwQt+7LGqjk0/ueXOWmfCsnYATDqee4ASEaRDYvbTM+phXA87WE3KD8ROPjowigJqoJLwYeQsdqUTn2GpMWeRGh+Wxetlv4vCgpqMJjDRQcN2iYpxnj7TeM6KE1S6DgeVGtuTwmA0cRABD3AygXf6L9sRWTUpxN3J2h9y+c8PzNraeFQOGWwZz0xEiL8mm87XjcujCBmUDwVZSTUCX1fc7sx7oxipkPCcljy56woNv1BiNibHoz3EA7EsDC+sCiSr7ZVu5d5JQ+ImrjbU5PGsehywNgS/MZelbaeeI0ahi4e7cwcjWSnlQwTA8SCjJLnd4hM886VwYmVjFDZvu0X/I1ZHBWpWEoxoZ5+tMUhgmvBYgCRY3Tx12l25to8rEWSVxRDONNlCRHHHjdq92A0ekcJl0bWUNbtG/8sQfx9DJrej8a2MPhEkC84RZVYKbDHDXvzuvwoxLA5X5FkLJWfFHTobhiUslWiMDkQzKMZ41JJxjLw3XHHc0+IKx9A==
X-Forefront-Antispam-Report: CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(22082099003)(18002099003)(10067099003)(260925021311599003)(56012099006)(260925021911599003)(260925022911599003)(261102123227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OcT4XdtSlhkMcsYIj/c6sFJZiKvLWFVlPjNPdyEgLkRTw+hVlt1mru7CctGZzv9dfxV9LjQP8GuT+hNN3aRKup5zHHZ5oYt+OIjEjNR7zbTQANhqVoQoG/AYtBZZtNWMU0n/PDZ9d/tN1cGdgc+CGDxAUbPvXrLbT8WGFugF7dmadpAtgfRpwjgAVi7pHhU27txLYDI66R0UYYUDumw3zROIGP6r6ykC2+SEB/1VcSaz8PZfQcbD+4zouQDdYEWkiVUqWLt+9ob3feb8WvBAZToecRVon4E2zO9g5vSCxApNo27arqDFVkq3kIODpInRW44FyFGVEH72g8DV8AkbkuTA6biMGSEqO8daIG80Na/rAyjpMeXTNch3+iPB8Aq+wmoOW/vxZgKIitfCKJeZvuxMKhq1YQnMMqbCXkhQTzHrxqytM4H+hg7tJJ/aLcVB
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:53:02.7370
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cff41f44-6c7d-4090-a3f5-08df5083f742
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000076.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9283
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_065315_543317_D93423D5 
X-CRM114-Status: UNSURE (   7.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wayne Chang <waynec@nvidia.com>

Add definitions for the FUSE_USB_CALIB_EXT2 and FUSE_USB_CALIB_EXT3
registers which are used for USB calibration on the Tegra264 device.

Signed-off-by: Wayne Chang <waynec@nvidia.com>
Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 include/soc/tegra/fuse.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/soc/tegra/fuse.h b/include/soc/tegra/fuse.h
index 14822f981fec..5063707839dd 100644
--- a/include/soc/tegra/fuse.h
+++ b/include/soc/tegra/fuse.h
@@ -23,6 +23,8 @@
 #define TEGRA_FUSE_SKU_CALIB_0	0xf0
 #define TEGRA30_FUSE_SATA_CALIB	0x124
 #define TEGRA_FUSE_USB_CALIB_EXT_0 0x250
+#define TEGRA_FUSE_USB_CALIB_EXT2_0 0x2ec
+#define TEGRA_FUSE_USB_CALIB_EXT3_0 0x3bc
 
 #ifndef __ASSEMBLER__
 

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
