Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BD8606A31D
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 12:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YAJCWAV8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oXNyslaK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yf6Q2P+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lKM237ZjE39970XqZAVw6U6sVfGisc27+wToeg+zHJ4=; b=YAJCWAV8Ee2KBJS9W9m+fxJVaZ
	qRzJolk9IgWPCNiknz+ZxvpHVxMBgPx6YHCBaBIZ7C6Z5tM76j3Z2SJHtxexgY0gmw5ccpA+7VTnv
	KfWJsT6c8OW/oVt9afAEKWYXvZ+CPC1i3ePt634hKQ+ei+Irnno/BD6/CecvSqr+dioJgFIhoJeDi
	wxy9WTJrYkaY2pDfUKyKW8v5pto5WTWIn3FSYmphd5ZOsFhvbbutmHOzuSfvhSopC1vecnXtpT/HS
	PLNt8WgxwvIH6Xk7pIxy5fh/N8r6oLPfPTBlD+8E0cip4/07/dXy4Rfpvgcfb1MI1k/JKsGnsb0hz
	i4r4cQ4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0E5-00000000ktV-3eqp;
	Fri, 11 Dec 2026 12:59:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0E3-00000000ksx-3dz2
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 12:59:53 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5BX1483865
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:59:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=swxVH44UfYIr5I869WXU7zpN
	VdZ1GToKwBQazlq4Cts=; b=oXNyslaK7fhMxPnIlGF9Zm8cL37plxoF6kccEXcy
	x+rBXcPiuvCin6rQGH5Z5xFZOg5UI2QzhrKNgBChoXpch0qZd9ZqxjnXEel/yWiV
	7/PsS2uK/e8pR+QkPmO+S4KoEzGd4hWAkkxo3tpnl5m16UJEwZcgNuGeFNbP9yap
	uz83xkODkLsk7J4I1AxXcPKFAdePQV+NO8L4AAomBVWjoOhbjzGQiPWbbgfxXguX
	0jkvIdrYTS77C/sydd4zAMrISHCVfTnIY+bhfCsBgUfczCVL7hzYSSvqedVM3oMY
	pxJHtPYT3sf3thQ9WjFcJi2ar8o0RvF2W4qxslpASl0Pzw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhbfr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:59:49 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55b9c13273dso11886071cf.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 04:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993989; x=1797598789; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
        b=Yf6Q2P+b6YGjWl6uiRtc86Fk/+o2r8L2dbqRvTSUsdzWlKEP/agS+q0GkAqHxy5fl9
         HVPdEGyWhgb0adxBz+sc5Y1WZHmUtuqd5mJ3WHuvO8nZlGjgd/1qYXrglQ56PecwLKer
         o+JUc2RBD7YlX0/c34v6/cLce8cL7HWlN8ayId5nhm6ra/+QqTZnnBFiYVSn5Ys3PWXH
         LqDxpidJejxZU4Q8Ihbcw5rUtbuG0HDGcxKRrgqp6IwTd3egeBBX8gst1JSa3HCR/Mh7
         aDG9SCf4y7njUGubs/BgElhY/IPLt7muPRMqbYilSV5AJyFekQ5fJ5l7aIqLVKwdlc/V
         z/2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993989; x=1797598789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
        b=MS6T6/GCvS7DaY/SSjUN3wCamBVs6b5qk3gyDXv305gWxvj3c4ehiHHn8ew1JFyC5h
         7bZ7yYjtzWb3mZiQ0yFB925niflIPhDIM6m1sEhI5AdD/Ix4j74tGPAubnCFEdK/wq0P
         FIG3ac+iVQfCVefomq3a0tBt73fimsdn6Opfn2DE+Qd5c/ZOYqb+UGQ6uTHhd+Ai6gWl
         4lzUeQfGhR0F6MatACF25VtoLs3p2xRHDj9YcQY8zq4eLXuxwlJY+rm16o8OlCBfhMRt
         SdV1wTg7+YzRys6xZQf9wPUuidh1cKrD5JPunna5lOgsMMaUb0xAHfrxLNmbHZ/XNL8f
         minQ==
X-Forwarded-Encrypted: i=1; AL+hErFiEhL48rQiw0FElCzceR4Ea//aEhYn1j43j3fwEGt9LSJa38tnCFxbxSNbTrGSQI7f3HvaYdIBahs=@lists.infradead.org
X-Gm-Message-State: APuU4Z9zDOgHN+lvrbkJkULS7xRi7YB3Qb3Ezs4+UBjaiKv5z8A7IGFt
	N4J9I6/pz7rZFdzoJL9b8qi/FWp8E/V3cyyaSt7DSb2Ah008OT74n9j8Z9I/0vWT1mqum01tjmz
	3qyHrnw9DEAxhKyyBgOIjzh470PUtbc6Ykb2luFFLshgS3MlUgMmOa8UeNutzbC8Rsnnk
X-Gm-Gg: AZFdTZdZu3979170kzPVUVOZl1gax8NxMrTq68D96UlgvpiMatgEvLmXfOpBTV1FOem
	sxY1iyvRgZU9ST3Tgcf7P2njlCv9pGExUR8X4CY20iUa+hX4zSQkz++HLhbpUOG2OKTLHs9fIow
	HnavMZvyRfQNaQzpVn9ukFHbODqF/peChds6xLGMymu54Rz6x4+2QhlYK9fZl8kMFVpEJxVwPUw
	PebKd+3HOMH5/L67FsqXGJ4DBZw77t0uTkuF53Va5C+x49937ITE4XzkQMBj+5j8HfTy2JwAdss
	H8I3G+iIj3Px50BTXnlOrzmxTBnTOUeyfAca2NO8ruVyFVtCQVq/un1Egz/CX3B7NvZX7/a8xMD
	dvuJZ8DxfpdbreUHzDFpHRi3kJhgNEz5XnoVRR1JBJyKAe6ZJRWXWX7fclD3IzAtniyALUM0M0A
	==
X-Received: by 2002:ac8:5e51:0:b0:55d:74e6:294d with SMTP id d75a77b69052e-55e990ee942mr44827871cf.22.1796993989084;
        Fri, 11 Dec 2026 04:59:49 -0800 (PST)
X-Received: by 2002:ac8:5e51:0:b0:55d:74e6:294d with SMTP id d75a77b69052e-55e990ee942mr44827511cf.22.1796993988483;
        Fri, 11 Dec 2026 04:59:48 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm44327525e9.9.2026.12.11.04.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:59:47 -0800 (PST)
Date: Fri, 11 Dec 2026 14:59:45 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
Message-ID: <2cglcopo72dbih7dagkowkdzkoanwoqtt5xe3tsr5iqbaqdhbj@uvy7qtqxwgw5>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: SRNoPeRAMLiGEGNx7-LrXKBQzdfzGBxK
X-Proofpoint-ORIG-GUID: SRNoPeRAMLiGEGNx7-LrXKBQzdfzGBxK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXzpLwG9Rht3ne
 nBlE2shJ1v1FDyflZUjEdPaDwgHqNFsCEUkzF9s7pyHmqtIPDbQWoSclgsVat7QUt1YjQOKCXx1
 zsC7esAulHNwJmn5cXRH6Mhm6QtzYrVecX/qH+DcFzGK6nDVo0lZJ4KqXAzkpI1z6duEmas3Ho2
 ktDbl8ARoHKKWJPKPSVdjqJbajLDKZ64q2FLjq//Du8eoRAwC9CT5uX3Mp+Wnot2CQpru3n0e10
 GFnnJYrRvaDQAjdINk4kRKoiCV2Mxesp3zUuv9l+YpC/m/nSadonnj3UiaxoAeVEj2i1N/pq+of
 AM/34LJCaSYmIwgHerLJTdkvQhvDHW8QrLUZ2z6ExAoJWKfcsswOYArw1Y4bgntm6VvFBaAlhkf
 yjHXYor4KhAuC0SIIee6YBLjD9e3mT1j0yew+UE8Wd49g12uhvnfoUksY1zEI09FtkZdujIrXpB
 1O4mSyzRZ2dJXmaK6LA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX64iSEhPGduNz
 BK5tHCksz+0FcJl41Zhp0J6yybokdJQ+8WIs1mEaqm9FESYgumHOGbbjKl2ELLFN4N9nHx8NOvl
 ag0gfosVcuzR86PlEp/yNaropGSFCOk=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bf3c5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_045952_023039_75353DDA 
X-CRM114-Status: GOOD (  11.79  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-08 09:15:52, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
