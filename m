Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1462606BD6A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 07:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cgxO3Qvc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oERCvLbo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MCmTvNtQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=adM4rVygbnAWbYVx+MtIQMq3YmZrH6vEfi6nf1RyaL8=; b=cgxO3QvcvFgSjxGkFN8uAYawIK
	g/uUPJZMMwVz+9NBkE4TOGwQwCPUAN3vi2e12fwCPUSGlWINN2THbsOF/kmPj1lEYKz/x3AHR8rYZ
	58/91XnAGVEy60QO7Aa8aYE2cHMIQ3hbGqYH94ggR7MtFdEweRHeAA/avGFMqBkyqlZHHyclXcXcJ
	RC3vxOPLcJHeZpDBw6Edis9GqoH/ysBL51AL+8phAY8ucGaElHj6QqwvkeWQbi7uAPL6YIY+jzfOf
	E3sPFUY+C5LD0qw4G3gAqNeSVRBrTZttaeLa3XbuXZ0/0dpqwVMVVAGF0LpFUIs3x3x/96nY732Cd
	9izGUj0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDJ-00000007OVX-20sY;
	Mon, 21 Dec 2026 07:53:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDG-00000007OUy-2oqK
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 07:53:44 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pC4H2421085
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 07:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7qfQwsbvBcaPZfTUo11Uaw
	UlpAgICAX6wBt2giyAZYA=; b=oERCvLboa7sn/vAKrKi00bu4zOuZULWa7hOsHG
	miSySse7fVxYM6FACnEnP7MdQ+4eUgYcztE48EXMp6pqs0D48jfj7JzCuuRL57HV
	gI4NmFE/fqOLvtFXp/85gZKbMOtvMk6Mm9Re4+FtL7jn1MGz0FNze1J42yvBx90b
	3IHJ37Dj8f/PCSYgip9BAIw3ZeovvegtbLCHON6DtjUYPlhDCLaYgYBre/UdGAy3
	TyYPbNey3Tvq7Y7v0Ycq1xvLFrRpTWoHbNE4f0sqLyzXv21Y0qz4d1iiyl9U+f5F
	kzSq/ctKrHifxMASgoHPNRcS/dwV/FAof1kIjV/J8binQB1Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jr7c6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 07:53:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so357115a91.2
        for <linux-phy@lists.infradead.org>; Sun, 20 Dec 2026 23:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839621; x=1798444421; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7qfQwsbvBcaPZfTUo11UawUlpAgICAX6wBt2giyAZYA=;
        b=MCmTvNtQ6ze2Y0bYWZCsKI55cgP0hnVFdCAotmiK356Wa+CiiMzznfjPtYjyE8TiCI
         5bCF2dHyjw1pL6tC/zqGXGz1Wb6qhQbZNDXvpF29tP1DWlFLsaTiQpp7vo5jLBa/x4HM
         8tLvPYXyjpbBNQ7rneEO8UHHbWRWUk96atXJHfvFSbqX8+3c39Dsgzfk4ZsaKGst1gLY
         8oQFRNFczmujstIHzUxAD1y+c9xb2c8iUHKuBeZ4bepWJNSBBx7lfPhCrrsG3ESxT1bh
         i6t4TQhdYjfSG34GlmXgsHuN0vsrudzjj4SZ8XXZIvBUxAxbHlrw13An7Vgt7JNbW/ey
         Zvbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839621; x=1798444421;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7qfQwsbvBcaPZfTUo11UawUlpAgICAX6wBt2giyAZYA=;
        b=kCVWJ4bPXS0J247fLusHd2uQLSYb5Ty9Te23HCQv4HWFO6X8awy2tf01crTMhUeRFp
         m61N3fpqZHzprnlNhVX5LtLk7vO+AcvvHdy87vn4/aEB+Y7J/yMxCUmR8h8zuYimnqBm
         71b509DwUK6eBd2JWaeKKBoOaSjZcEtDVHWvY26zH2OMUDbtyGturrAhMCHKJAK3oiM0
         7U2x7UCDIRbST5OGeS87oQchKtyBheTLG1e/oqlGBx9sNIfxiLN0B2iuKNmujIewrsR0
         gTqBm2beITshyfv+/IPqYNv2q4OSYTqPjAkB+H8+lzw5vzROdI35Du3hw1VkLxPqxyrS
         l8NA==
X-Forwarded-Encrypted: i=1; AL+hErHfuKwS18tkygEzpYpU/1n4nAPP3nKSb/YAJIqa0xJLQojDRjLyXXDLd63W2akitovWS9Bxa4uwHaI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFprs2dANsfqzZVbJPadcogUbCD4ZrrDu4fIeVaFnxIif33iQOC
	LhRfGqe5uN61oY4yeCwen/R2K2SeUPoVHjI3+0Cq9D+HfIz3boGN/QRO7/zphQXxMQZzj+8LnEq
	wMfUszPjifLsCc9j7oGgp05aRy2DslcWJXqrG0cZOFqvAbAvm2g7iEaBd3QW7Bc+PbRU5
X-Gm-Gg: AZFdTZdukbAfMA0kGdEL4wl7msSYNfxJAxEMfqJel5US/j8qhg7s+aifrH6yrxBWrbL
	De6qNhW54SJw3CnHUeDD6wLDuE9knuTfYzwRpQqoR0uSvujZy3mWAfqrmOTRp2vdrqJZVvmB5+C
	+3ALZ0bvUWDeQUG9il+eLREwupRR5Oz77IjaxUJhx5ziExKqQ/JNryT9bpWZbzxVcAZ0vwazjcv
	SmdfLZk6OqnaC+PRNb2xkvPCXehP9kAzAbpE38mbrn+p+bTDiqHwsthMmF6BzuNqQDVN78Wd2EW
	0j8HuuF9Aq3wjhgK2EnS+sWLALeC57NtpbjsNoPbbhhannz7vw7aIkZ9sx+5PwUrQOT+s/zy3An
	lsemnCEaUB3EmSpPMUJDMcDLTskPfojkOdjvkwIMg+5MdSOlO+WHSbHMlZknNNjjLgoXZUpSDuA
	pQ/GxQ9KpfOe4DgcDv
X-Received: by 2002:a17:90b:5111:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b9b3d575ccmr3732966a91.52.1797839621485;
        Sun, 20 Dec 2026 23:53:41 -0800 (PST)
X-Received: by 2002:a17:90b:5111:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b9b3d575ccmr3732957a91.52.1797839621045;
        Sun, 20 Dec 2026 23:53:41 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:40 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Subject: [PATCH v2 0/3] phy: qcom: sgmii-eth-scmi: SA8797P SerDes support
Date: Mon, 21 Dec 2026 15:53:13 +0800
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAOnaKGsC/3WNQQ6CMBREr0K6tqStCOjKexgWpf7CN5ZCPxAN4
 e4WdOtmkpfMzFsYQUAgdkkWFmBGQt9FUIeEmVZ3DXC8R2ZKqFwqceSD8Y5T4xA5GRdDl8W56Lm
 1AjKwtTQSWFz3ASy+9udb9WWa6geYcbvbGi3S6MN7V89y6/0ssvxrmSUX3MgclNGZONXF1ROlw
 6SfceDSGKxa1/UDkv6YkNcAAAA=
X-Change-ID: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=2853;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=UnVx+79Rs/dxJ4pcOz0QPZqylU1M+vDO2AmJ1uGytbU=;
 b=rcR9eGfQ7l3gmCvc9ju4Lul36+kHhAXgkGhQomwB1zGmCRYUXIh0aMC7tp8kpvtJXHd2gUZ7A
 dUy6iud702oBS1Xayvvl86dJWjZ2U+M/Op9ODbkmc7KRXcm6w4yvqxC
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: YVq0TipoUJxgJ8UuBfMUOzkRs8IzJXKK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX6ej0QX6vZQY3
 chKZOuazNMyO9G1cr7usmkTj5qyQ5+H/czdkXJX5XhCVtdBPgtiAC2oiR+GKGuilohIduWVBr0j
 zNA8M3r3JMbAF3JjNlXlNDVaIraOXZk=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28db06 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=JfrnYn6hAAAA:8 a=j0S5Nvny_TmOyr5gw90A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: YVq0TipoUJxgJ8UuBfMUOzkRs8IzJXKK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX3LDQis3UUbQ2
 v3qQOZBeqEKmReYjEz5uOGCKAPvubb6jqiSjt5ANm9WFQ8WD/eu2svqiRHsKbJG1hybLdqDiP15
 sDYbRwMh+nIrJTXWQ4qEGuFYiZfftmYTzDWQutILMZDfp2evdj20XaVts13WnCuUSgdOqhYn3iP
 UQjA2W7wVBa0tY2RccSKRfNCVhJ44eD06u2NKL2jNJxXKdbQRGfqg9kg4Vo9l00YIBPu1pfcefv
 6HYuFdGtQzo6ALKgxz+68+rv0S4OMLM/f7qz+QDVQ2iVjw3H2crGdK3vsUbspir2jZ4nB4FrmGc
 83ACpekG87ird5AiRtyS2lO5TpouCDvlBKmc/xwhM6MUKYJuBqy60FyB9aCOEE2hujf9wQhvDD/
 YA85xF2IHK5qpqqZejXPEOBie3YTtjLmBD1dtCCnFlvV7u18PGJDC2gy49/jv5Of2tMLkXd9dAf
 XUOLPUitOMzdgEO9+Kw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_235342_717924_10A4489C 
X-CRM114-Status: GOOD (  17.06  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds SA8797P support to the firmware-managed DWMAC SGMII
SerDes PHY driver. Unlike SA8255P, SA8797P supports only 5GBASE-R,
USXGMII and 10GBASE-R, and has two SerDes performance domains, one of
them used only for 5GBASE-R.

Patch 1 adds SA8797P to the existing SA8255P DT binding.

Patch 2 moves the driver from OPP to the performance-domain API so it
can handle more than one domain, and describes the supported modes of
each SoC in a table. This changes when the vote is applied and dropped
on SA8255P; see the commit message for details.

Patch 3 adds SA8797P support. set_mode() takes the domain and level
from the SA8797P mode table. Moving to the other domain while powered
on isn't supported: on SA8797P the SerDes is connected to a fixed-link
switch port or to a PHY using a single host interface, so this doesn't
happen in practice. In USXGMII the lane rate is the same for every link
speed, but the firmware scales its bandwidth vote with the level, so
the level has to follow the link speed; this patch also adds
set_speed() for that.

The users of the SA8797P modes and of set_speed() will come with
SA8797P MAC support in the ethqos driver.

SA8255P keeps working as before. Tested on SA8255P with SGMII and
2500BASE-X: networking works, and the SerDes vote is applied on
interface up and dropped on interface down.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
Changes in v2:
- power_off(): also set the genpd vote back to 0 after dropping to
  the lowest level, so runtime resume doesn't restore it
- probe(): return -ENODEV if the single performance domain isn't
  attached
- Link to v1: https://patch.msgid.link/20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Jichao Zhu (3):
      dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add SA8797P
      phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
      phy: qcom: sgmii-eth-scmi: add SA8797P support

 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml |  45 +++-
 drivers/phy/qualcomm/Kconfig                       |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c     | 292 ++++++++++++++++++---
 3 files changed, 304 insertions(+), 34 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
