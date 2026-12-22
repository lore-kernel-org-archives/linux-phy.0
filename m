Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1683A606A338
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 10:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gk7IBpkS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PSbUmx2b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GuXUqw4E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JYFN0ueHsfQvG4wzgopwpN11UKlnJHFn7D27rieifiA=; b=gk7IBpkSJcn1NZu+ZthGtPzXPn
	8ulL02jB40ZcLwbA82J4Sdbr2euRMzxBaOn1dBhfV37TbXNDMaB1YZbnTdT3nX3s89OQf9Vf7viXu
	YsX6nniQxpJM77wKSrSTkfSBzVv6XJJH3//bUmpX+ti3PC+xLfMHxK0CrjGLEAgrt2FND8VzbFple
	w3LilaiVC09ng5knYGhsC7W6AjW57QZ2/1/br5KlDqmlADpAr25pqlMIZ0AT135QUNocq/L07aM+G
	PGqolowkSHX1UJE5smSOtdWZ0rbPHmzj4vxBZ1TtnUiv7DxMlXyMkiUc5ScQRjUe+xSMFrUISfBKT
	2VctYq7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxZp-0000000ASuM-3Vap;
	Tue, 22 Dec 2026 10:58:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxZm-0000000AStx-0mCa
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 10:58:40 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9nkgb3412338
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 10:58:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cTAju0FI54ubGLBJVRgR9H
	mNr4lr7LJs76mDa97TbjI=; b=PSbUmx2bSYl6rn8UfG01AbccVmlwPFhkObCyM2
	TUebAOZmPXuOWlifScYV2I2jsnTzuFZpDBgLCL74G1SeZJEFJdu2ZO3y7Mn0eWka
	orBCcttyp65+J0Qfx1NJyhNtouEKFbTsHKk+mO2XkuE8xJsY39Rf5QN2SLPdQpp9
	2MVsTdSZuCcfBUjWhmxa4DPjHSUFKvpUCP3bn4qZb/rQNxb7sz0lJeub0bug0te7
	R7tvBqSEfR0SFsMqHnNOHZ7JoCOC+ACM32sI/JZRuPsqYvRia5gFzvLxUlPMQ/Yf
	AYpC0nyXusCy4lKqTD2IrjkxGfZSYLMHg/6MXuOviCRPuryg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww07a6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 10:58:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17334f36fso7329335ad.3
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 02:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937116; x=1798541916; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cTAju0FI54ubGLBJVRgR9HmNr4lr7LJs76mDa97TbjI=;
        b=GuXUqw4EjiJ9lALEr18yy8pbUu+xp2AZ0BXup5xwbh0YJCGbAAUSmOqSgn2OJlc5Cw
         4Q4q+xGcexLT9k+8FicD7PqXPBjWXdzYCyVjqdWGDXdPpFfJpAKi9BSjifuH0vRTl7Qs
         YOK3aZ3Ay+HqtTQIo1p9n71syMbzzi3B7JjyS8jSeKm4jd792xp8zqzHxExQYEzvRgRF
         MxzyxNGCj6tP0MhLFuQkPsbnGS+HLHTlTI8SIn0h0K6m3Iwrl7lfXG6HIALpGx5bo9S8
         s2VINGqY5njSWVnYBOsJvIJkPmvXeu86f059zt1RbgoCH3CbzrWZlJ46y+n15yNMbSBV
         fwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937116; x=1798541916;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cTAju0FI54ubGLBJVRgR9HmNr4lr7LJs76mDa97TbjI=;
        b=VDU/EnOI4r/wPSOGDL/YU6/9504lwRwuS38cuBk11uQNy5aW9Mnw0tKQm554tYcsN8
         QdS0Tmwm5VIs1iYc5mAztqTtQowR0fz5ek4CH0mWeGQBmMa7+Zv5WMQtD7AXvjt9BBFa
         jdC8sKIcs1Mt8YxirKv2p5BHgP0xVEmWU4CBlhY0zfx3mpBs3eySd5LJLq24xZY/dOhh
         K+mLA5Y9xADTHm2zZAHAbBE3BPlN+gYWGNghARHfFF+QwYx8Ldtvpt9xq7QFSRMoe2vI
         L2mUCM66ziTCF/kqBSctmX4h5PnEKocCKfSW9ECUr9rJI6V+02VmU/fV7+BHnMair0up
         VDOA==
X-Forwarded-Encrypted: i=1; AL+hErHquQEMdxxm3vwfFe8AtoN170n9kDmgwn4Dp6FOv+xRjfS9maPhk6vvwT7yc8Ruqre0dHCEilBXfgY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHVvhWUHN0v9R6/bnbx47QigRFWZVE5BSuEefvGvh0g4AkdXY63
	EEpdQUSNx5o9qPSvOVPUw4gSjrAVPnowK1kU/hLcaxCFxpPSfz4GWf4s4M5qp8/FmCFxOuHjecl
	b27DpMxlA4cfIaykjHCCfn1mZxoFqsHokLDROF6Tolb4qzKTtSZb56oz2BKv3+3wd1jPQ
X-Gm-Gg: AZFdTZf8ZFOTXADkpSRWIg2tqKqw5sJsTqRcZZvsL9WcRSOyPCXri4I2d/KnVMOpWdm
	iVJggPaL1kaT/lFvLeRJeIslnMRuvz3YCAlRfo0mwjXC8/g8mbqRq72ctG7WiFeUJ5L9yvQ6BIH
	QAAOXuBa60UpF6dfgF7zLc3WUklNzbn4pTCnNbE5BubWDYiAL2cFxhjN1prg6wRY5EDrsQtPJ7w
	w7Gfyatk2y+IJ/Wi1z/f/UJSKPtD/a0YrZKNzoMpvRUfnozKQ4GeGioelEx2SxvAytM+a9SctvI
	dxmDhH4aUsizJZeZg5pQzCLQ1rwLnkXc13k5y/622b3Fb4IIGKRIeGL8XjZm1HHcJYlpfZlepOu
	ljZk5NW9x0w+2YdBXLo6Sl/fYkIVJQpQjqquJ3PHqjvKFMCeG818RBY6DZVEVn4XF0XML4wSbog
	73/kXhdEz2jOUX/M9q
X-Received: by 2002:a17:902:e5c6:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f7721290d7mr13767075ad.35.1797937116049;
        Tue, 22 Dec 2026 02:58:36 -0800 (PST)
X-Received: by 2002:a17:902:e5c6:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f7721290d7mr13766855ad.35.1797937115565;
        Tue, 22 Dec 2026 02:58:35 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:35 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Subject: [PATCH v3 0/3] phy: qcom: sgmii-eth-scmi: SA8797P SerDes support
Date: Tue, 22 Dec 2026 18:58:15 +0800
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAMdXKmsC/3WNyw6CMBREf4V0bUlvQUBX/odxUcot1MjzQqMh/
 LsFXbiQzSSTzJwzM8LBIrFzMLMBnSXbNr5Eh4DpSjUlclv4zqSQCUgR8V63NaeytpaTrn2oLD2
 lHTdGYIwmBw3I/Lsb0NjnRr7ePp2m/I56XHHrorI0tsNrUztYd18LZLsWB1xwDQlKrWJxzNNLS
 xT2k3r4Qx36YKvMyR+chH2c9DgjIIPkZApQ+Ae3LMsbnGalEiYBAAA=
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
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=3453;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=Ebysb+cgbXLagEAYVI7Vjq39ziL6WFbOdslK5H5uNaE=;
 b=ZgVipQOYuytlt34kgahz6+Br+4Q5Uv64k49eIm30AJ22b7MHav3zDEjQs43HxrrVwWSqz2FOb
 56k79H1XHfADbKd5GcWWV3yA3txq0Z19EZjmyFd0JrbzNSWAEPSJiqA
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a57dd cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=JfrnYn6hAAAA:8 a=aFpG5b1UvQVmqxsDi7cA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: nA0BbEgsktXDdzKOXRPDok52VtDFKryN
X-Proofpoint-ORIG-GUID: nA0BbEgsktXDdzKOXRPDok52VtDFKryN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX4L4rQ8O73Vmu
 LFBjG4yZa/1iOyhmkQPgPqY4SjFfOYx2rS/lzrqr9IurVpnHo/ZDta+1JtWdpMBs+Uf1yAJoLXa
 oUBCs1JYdwLL0J07apw9cyMedpXjyCg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX66B/bQpiUFIp
 iOayq5Q0IRHjZS1sMuve6SKiWw06d100OHux7aPeym2gQarQ8uAEc4JQ5/kIGF9vjh2c9++OC7r
 CxgGT3enc1DsO33HTM6D42MY21VBeAocAueMQACVmSxM2+lGQ4z3+uavdCY0Vts3qsjj62Mw0k8
 nMzydGHFRGxoKpKtSeOC68iqPu9PpXCudhCTGh0HqOz9mwmKhCW4CjrRY86ZbUAcjgcxYF2WWiv
 ds4ZJVZSqnpP4GpBZ8MjCJztLTM13FJiiAY2x/8o0psW2NBXpy1VieWELdfsjCIjJ69NhzCbVqI
 yJLd4CbX1DCkFF5aX9R5vA/pI5JIomS3gkkccwa7346SpCc1rqdbSHQqB4tKbadJDw9WXMMzgjS
 gHK8iyubZKgg9tS8tIJYprJu7hLFWmroWyb2sGQ0+joHw8t5yMqwzh2LPAFDDwmnjbDgaIdt+Cm
 mHNGtc3iKz+IunglFOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025838_359230_BA27BF24 
X-CRM114-Status: GOOD (  20.52  )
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

This series adds SA8797P support to the firmware-managed DWMAC SGMII
SerDes PHY driver. Unlike SA8255P, SA8797P supports only 5GBASE-R,
USXGMII and 10GBASE-R, and has two SerDes performance domains, one of
them used only for 5GBASE-R.

Patch 1 adds SA8797P to the existing SA8255P DT binding.

Patch 2 moves the driver from OPP to the performance-domain API so it
can handle more than one domain, and describes the supported modes of
each SoC in a table. This changes when the vote is applied and dropped
on SA8255P; see the commit message for details.

Patch 3 adds SA8797P support. set_mode() takes the domain and level from
the SA8797P mode table. Moving to the other domain once a level is voted
isn't supported: on SA8797P the SerDes is connected to a fixed-link
switch port or to a PHY using a single host interface, so this doesn't
happen in practice. The first set_mode() can still pick either domain,
even after phy_power_on(). In USXGMII the lane rate is the same for
every link speed, but the firmware scales its bandwidth vote with the
level, so the level has to follow the link speed; this patch also adds
set_speed() for that.

The users of the SA8797P modes and of set_speed() will come with
SA8797P MAC support in the ethqos driver.

SA8255P keeps working as before. Tested on SA8255P with SGMII and
2500BASE-X: networking works, and the SerDes vote is applied on
interface up and dropped on interface down.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
Changes in v3:
- patch 1: add Reviewed-by from Krzysztof
- power_on(): don't vote until a mode is set, so set_mode() can come
  after power_on()
- set_mode(): the first call can pick either domain, even if the PHY
  is already powered on
- drop the hand-built dev_pm_domain_list for the single domain, use a
  helper instead
- probe(): drop the redundant active_pd_idx = 0, priv is already zeroed
- Link to v2: https://patch.msgid.link/20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com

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
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c     | 293 ++++++++++++++++++---
 3 files changed, 305 insertions(+), 34 deletions(-)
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
