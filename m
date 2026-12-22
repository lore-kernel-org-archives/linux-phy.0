Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB217606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f0CNmoor;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RfsqrVv1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PmzLpGZH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2upnuMzx/4vchX0fgmUbJGMbFpBB4D/Gk8TP9O/5H6M=; b=f0CNmoorduqEXWW0e5zwYhzw7E
	+DunWsixxkgjVfo1lBpTkcSyGJp2awxgGiPvktbYjvBBF50eIA3kitoH6hmubG8XsaTMAKuMyAJaU
	aI/lEIV+B3iBzio22zEiY989efJOuN/ao6Hty7chJifUaZadAVj+4Z88DUW7uA3OLqJKyO2Tupxbl
	byhD+X5YKZ+aMlebR6QW7I2HGKEQCg5LhDLxmanxYWf3buICnBQ7M8RRmw0ghOtoKI+2R4em2UFjj
	xmCFKClBhPivK0zVs4y0q1hvLJ1b3R8/sfcyM4qTj8ipqmxeafCGSdz7/LVOVY1lpP8jch6As0r/H
	SZROTzqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvao-0000000A9Po-1kj6;
	Tue, 22 Dec 2026 08:51:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfval-0000000A9OS-37aU
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 08:51:33 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5UvuK105835
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 08:51:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=; b=RfsqrVv1i7I8D8zc
	Lef6tFFG/vGJzAqdWgJekV9bEMF/CVGfQz0EvwvFsllJJ7oPRl4PhqZh5EqdLHY1
	GxyGyC7eP2d3TzjvEUAHpecrGSJpR5VeqqfNAfdJgOcQGxhSjL+CkBBnc+eWdHT6
	PjJcZmTo1RJ5yvrCtqUYa3XgNePGNCHmWtitekTgKKqxp0CMkN6NKRcfDJPdoofx
	FKxtL89JytASgPjvJCBUmHKL5IlESOir+2R+nZkqpclqv2esuEoMfbW53fq23oD0
	C01P0yHBwmX4QuHJ9NIyOiMbkkwHwwc9HJcEKzKUFBn8oyemHXn84MJiwbvxkktM
	89gPRw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t8w6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 08:51:30 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8eab13d75efso423732b3a.3
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 00:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929490; x=1798534290; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=;
        b=PmzLpGZHhUGMwHiCMIL6n+1JVo1jbL3gondQpPEbYp9qXhAbgPjb30KaoLC5z9DOOf
         xQWZSxV5ABnOR9caDNPlGu8a0DB8sfK9FcZPziK0Nr/otRqolM93G6Crag5kQ4vbD9iu
         gTqB57aZW/std2tHqTkpEJzgyfJRNVirQZS9nbzONubTyn4S876MSYC8D21CeuARpv+u
         AyQFQiaL4PgVdvte0ZXG3DQowTYnRK/VV5pDb1AV8soR+ZLi4QMlLcPblapqCx3zyH8m
         prOzjeBbdZ1LUlaqzXu5HnYTQQsa6pHbdy9OuCEc/Wf0p/HL7392KFL6ltwj2Vo3Q8SL
         tCPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929490; x=1798534290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=;
        b=a6N6f1sxtDdyGVrjwQ+MCI7hfzn9paAfPqTdjrwFFntWpTUYZaDF5sD3tS6bc51AoW
         JGPGbC+PTn2v8Mr2VU/E5kSHHmr7wddRQdQ9e1EFQd6C1I3dbCKHvUwkbc/+A3/HttiU
         ROwEf11DN/0NKOoC0bxYm4bvvdHmtTw2LQgF1vQs/2F+wUklFP1PnRhiFx6c1YrY13Ti
         417RTXlJia9yMhGbAWv8UqmuqBJZZWI9q/N9wKtATtDn7GfX874a8GCgDOLPaTv54K3e
         LImzXdtp9qoc4kuCjbyfa1T+yqlomT1tqpdjMxmnjYWrAIWle/Hdloxcwu9kH2WPKYqB
         wcgg==
X-Forwarded-Encrypted: i=1; AL+hErHDPnKruyS9m+xOD7Dkz0sb8ZAVRGKknzrIsCZwW4nOJrIwMxvaoqFGDZMsml1Po6LGXzjoVUWmEq4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFNnlQs6taYBrOx1bXONby42IVRmEy+0pA1hG2Plb5nLuTOa0xZ
	9tq7AQ8Obe9ArsDIiGo1kggZartPaOozvZ8drkAnwQ+PyB2RN7JvEo2yuJQ6rTgVIvoDIZyKC+J
	q284RJqwWDZlOOjUkWQXBa22tK/HodXk1ev248ItcCmTLkL798ZslI1OLt8euvWe4s5XF
X-Gm-Gg: AZFdTZfFwd6mCCC+7NNebPt8HAB99GGAmXI7TnmbxHLsxfYisMPTEnTt5D2mxzKIBSq
	TrdgIjsj/Y+wEQS+TCidgNnGGJQFAAqosHDXv+0BH/zW+lpYzQ7wzy/Zlb0TESuNSmll2axsNum
	elezVIZAC7/iPCLJcHCsi1AVHK7aPCX+KulL+XdgoTHi3WYBdBPaEscgoVSlUSAyBkM8/NDqVvR
	PYF3E0VLo21cFOkEfixDVgabPaDfMEuwKNpsTjo5gK53n4QBAxzCUwpOTYeUEk2RuAZ/RDV/+mG
	VrD8Z9FzSftWV4t28g8oF6vgZlebyO0uiBxSmHCtwDNx8xErC9ZYAiQBy2bvy2x9ziBKxmm1VdU
	/y6KYv/DmnwVYDlf9PjadNLwRFVtHyXs3awpaZu/6AVcziIUwWWOgeXDmXeXAtkiBAJ/B7RnxN+
	xVAqwMNlYjDOs9bTIZJoHinF0m
X-Received: by 2002:a05:6a00:1789:b0:8f2:3e45:5059 with SMTP id d2e1a72fcca58-8f274d9dd2fmr1261609b3a.30.1797929489538;
        Tue, 22 Dec 2026 00:51:29 -0800 (PST)
X-Received: by 2002:a05:6a00:1789:b0:8f2:3e45:5059 with SMTP id d2e1a72fcca58-8f274d9dd2fmr1261586b3a.30.1797929489020;
        Tue, 22 Dec 2026 00:51:29 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:28 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:21:17 +0530
Subject: [PATCH 1/3] dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy:
 Document vdda-qref supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=1006;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=PpaECdifnkL6qQF4nZ/EPsaOGGy8DJn0/IzyA2Mp1r8=;
 b=v7k3lIl01JXUDK2adukALLpQJ3sMIeBZSju7BCijrghEER3mVgbYZpuWMJdp2J1MHuu74ilND
 rprJ30OR4SNAVeUomO8Ek8IDBPoJ0vKOta9QD4VKzWG6GhHpBSxLb/3
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a3a12 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ZqxqvCpSxqKBiQN5LIQA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: bp-yx3Pfc7ZtoCYzXbTFYEhbEIwT7vwq
X-Proofpoint-ORIG-GUID: bp-yx3Pfc7ZtoCYzXbTFYEhbEIwT7vwq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX0R5+dIV5lCgH
 mepjXgvE8H9pNMk3nhaR1ZuSmhhu7ls03fmYDoC9mmKZzBer5YCl/VIgHteck/9BYQPJHk0hIvf
 T4G8dpeWaxZgsQii5DWERlljSY7atio=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX9NeSnb8JkTzt
 PcXrJ11Zbl3cwM0VnppRjNMgCJbrgWJRnr7fN8TUVghDZufpRWEcT6sGHoA6AgQFtOQUpYAk6VF
 i0N9doQ1l4Blvsu6dMKwJjrbI30rOwOsJYsopkzUyjfpXWa/jHyf2oUhMrYash45+H8gkBfCgeQ
 rrmT13t/J+juMFplNCqKbXrkskbiibR8gb9SvHVwSEyjg2uFC9Cyy11V/fofU7fa2omF321aLjS
 qrL5ijBfiOJDo3S9F2nm8i2hO7tT5ZlM0gfyYrompYhHwemg+v3ZtnrdxUu1aJ7Ag5kyQmaxN9L
 UWtE2ZuBlTtFSPpE4I9fCFhJvipAMdqsykNm4n+RYrL3541TShnmydKXKImb7JqQIieH3vdw7V2
 6TH/3CWATtVbsY1r1veGSvsgcuRqqnWBWcIhzwotsihp95/F8M99diiAMpLGdq75RDHmNzdO4nu
 8IrL/oQPl41xGijpt/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_005131_906011_656A47FD 
X-CRM114-Status: GOOD (  11.37  )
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

The reference clock of the Nord PCIe PHY is routed through the QREF
(refgen) block, which is powered by its own supply, separate from the
per-port PHY and PLL supplies.

Document the vdda-qref-supply property.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
index e8a779bcfe83..666f9ee0f4c4 100644
--- a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
@@ -100,6 +100,8 @@ properties:
 
   vdda-pll-d-supply: true
 
+  vdda-qref-supply: true
+
   qcom,link-mode:
     description:
       Reference to the TCSR syscon register containing the PCIe link mode

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
