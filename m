Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EF8606A335
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 10:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=To2dIAU5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWBArLR+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TIyWs4YS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eEr5XEQw+A8xCg6KGdbjiNjmKUN47GCwxU7Baxw/0Oo=; b=To2dIAU5olDU+XW/F5j2dohw9h
	BaKTDmmqlQc2d8ZJzg13uQ3lewacThBJgRDjj+9k1P4F7obAuu92VDe6f0FMrO4va0wIyx9X/vT6o
	5k5q10pttCFfALQEIkymr9WNjvlHpCAPBi1kyKPqvZcKtm4EpjITbFEz+9UNyjW0fQOF4EOblV1B9
	9e6lmLQpw79kXrsdfPZVBPHrwSrlqZmQiaeOJSy4VWtj/+xyOoxUZn8QLjLCE+VVajjfS74I2BbeF
	7oXsAun+rkmAIkJOxqXdjXglTcU/LiLHtJaE1Y+9/f5DpVHtv5nVWlMuHEivSLGTT2EmT7+Y8cWEn
	xGWm/tQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasda-00000008mjS-3nhP;
	Tue, 08 Dec 2026 10:41:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasdY-00000008miU-0q32
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 10:41:33 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887MbZ2872518
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 10:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=; b=ZWBArLR+Xi0x6fpo
	oHhHN6BOU1t6J3x8Nado/qFUzHdq4BEkYfomiJ84bSUsU3Zeq+tfOLjpDBep0kRs
	NH3H0sNKslHujFqM78E7Glm/Lp4q0WOCFK0t5hGBZ85ZL+TNXegofmJUX8BH39Yo
	xPkbo1QlV97aAdTa79U2N2gx+fgFXebhH/xvqttu5BOLino1LQ2nkiogvOCotKNu
	DbLrJbfBXP2rYyKeYd2aXN+1iYgqDJ3Z7X2wuEh1HyyEvGBZEEtm1Kv9k87pq52S
	GNHhdHMjXrch5d5U425lyhzxZAgE2pIkS15QXZcvoRKMYGoJ5y9dnkgQDyrMUbUM
	SOubOA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8j16-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 10:41:29 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd97f89731so449664a12.1
        for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 02:41:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726488; cv=none;
        d=google.com; s=arc-20260327;
        b=VJPoceqzSQVu3QUP1dwd9K0DK4m64rs49779h+VKeiQVEbsBtPaUfKZn4UvxFI5rPY
         sU3TpvI5bo5uVAC/7e+hUUYMf77ryGTM/wEvRT/c9t2inMePn2ChvtWTp5kRNqrHjHXV
         yWHd8vIlQvEQLPfQ/SJJTTY+x234ly7YN0oGuauBl3fhjkAI6tWrfixTUI3mbJ0bhljX
         g4HmLXEjgVSA3HdclxZx+QQkXtHgdf1l67hd24L49xg97yUUFlBXG/niBvBe5mkTd0Y6
         Fi+QWZVh+FdEGCEWl/LmlaJVlNyzneEwCBOC5i2waaEguAI3qHLOkxsXlb6gfug1Ytq0
         niOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        fh=8KjIv6TKmuqLWR7rLXZdbZhRk6QgyJDTDyCEVl3EDRs=;
        b=NOm7l8rdBWr4udTHeb+WZg14lF2bojOuR/Q+CUrWFSbM8/ixLK0vv39LvppvMFtVUz
         ZiyhbW65hxwGlrUSn5PnxtBdzjL2BNvooPeM9b9r6z0VQgPFSvjAQ02vYTG74N6RAhhg
         /d5n6oEl4OqMxwFFZTo3ddlW5p6un85VE78qWOfZ9u0wzYWc+ncVPcYBs0RtYEeuqOcJ
         iLCqXrimk/vqER1vcnELE6OYziIiH1SMGsGLc/sWuj1cmMCTXcGXfEOPTeCIL7WlhxA7
         cGNp+3NkG71RInGuwoWoxmU0dgJuAr/iHUaqjIRomf+VFMVWSR9lr/LkFpQea99keSUA
         CpbQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726488; x=1797331288; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        b=TIyWs4YStOtcEfmTm4UaDqjNzzXeCq7RPUuiRo84ff42mKguowAoZi5E2wE0jAunwQ
         UEInpJndcRmlAjOwhu1wwoI1+4mjuaH+4t8AFXkN1P5yMv/aJDPIzPh+N2iUZwNnC9F5
         EP+pKPqmsIGqb3hfwNWmui29iu7++cpvrUz1LoBQ6dgDLCMIPmzOjPxO1NeumBVXA0Mj
         2U1FZDOT/52s4zxePUOXD9hhM315QhhcW+nJEptCoLEQAvA9Z1UUlj+5Yq9lNPnLWG8F
         d+tMQHlSTl0biTyTST+NSwAARMO8onuSMU4bhiPIotX1kQzeKmdpe4Bvzl0bvdwIPv6Y
         Yc6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726488; x=1797331288;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        b=AFjlivfjc3o5pFUOGYgx7NW/ddJ1zI/sMqHNRY2kxCVVJjU2o21vOmjVKrwa+Cao5g
         hlSfiHzc+pWcpux8R4b0qJ9shOcZlIxSzcxujE+iFa4FyX0o7kQzoWUlCQEg66iFccBT
         X/xu9y/1nca+VZjOu3yv+ZeZvNeI6krjxbv59ExIt5fh3mbipUJAg6vgeJQ0vXIzPafy
         1spfdpsddRkWTKPGK0DqZ/MZRNbasoV843+Hdl7K386Ofwt0HDnags2v3s9pmn4+wAzJ
         wt5BJwBAXHSIMdm42ueJ1RtMPN0xe9l04vXon67EFN1YPQNaVjrQXhHFs3anIsJlyNpC
         vGNA==
X-Forwarded-Encrypted: i=1; AL+hErEli6443p91uOlYXEcLjLHddyUeVckfsrHQuzs/8NXZ0aBicHY2oZh/eVXhVhMM6qFufaCZTz96Wn0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHmDhYbq3dHrNMuPzZlA3p7lZEtxWWVXXmCLy2PctjnBGuz2+Lp
	1J0DEaSqUw7PzN/ttHq1h1cbN7yjRCMHxprcG4wd7QosIAwcPIlKdp1PoZOWJNtyd+j2CeHyRRt
	sxXl+lanuoy5M3/+bB1/Z/CmcYSt06iEp9KW5DgLMoZ0un+85IgAps828LJJdB4Psl0bEnBd81q
	k8PqzQ7KqMwd5V8WkqwXUQLFO4TjqrB6hXf5Kzr4tubL0=
X-Gm-Gg: AZFdTZd8R4aht9UmnZkXDBxoIrgXe8TGrm0NORShWXI4kaNRZ5cVpfX/xRUQEn1krgK
	0a37uP4tNlPLR2vMQ8bpKIZjFfwV5xCiVLn+r9SCD5+bAqkM/Njet9Y8i3iX9DDoiPw0w7OmEno
	GWqtaJSCVfk03bCj/zsb5p9VEtkfhh9xJhM0md5aJCd9wpzTTuY4MrGmJgXg==
X-Received: by 2002:a17:902:fd88:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f3fe845500mr16140665ad.37.1796726488129;
        Tue, 08 Dec 2026 02:41:28 -0800 (PST)
X-Received: by 2002:a17:902:fd88:b0:2e9:199c:f800 with SMTP id
 d9443c01a7336-2f3fe845500mr16140535ad.37.1796726487655; Tue, 08 Dec 2026
 02:41:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:41:15 +0100
X-Gm-Features: Aa3M54po2wWQmUc1KaE6FrbKxRelc_z_dqebU4nmyMk7ilGeoCpnZppYCGhSL18
Message-ID: <CAPx+jO8+JCNQ4fMqvGjrL6Gek8HgnUVA-Yz6JkBXBMhP1qzWAQ@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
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
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: qek12Cry5gAACGeem1t_ukIdjoBQwmqt
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17ded9 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=YItbXUUC7HZeSR3BX0gA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX264Ufl1hJgND
 +jRPspHZB1M2YidQ8TaH7+wmk3LGUrCm/svZPJLj5fYKyYvZ1U7c4ODnvAWpHBsgnm+T2aqfc8f
 ss96kC0wC6VEqnZ8kYonLOHOZvEdCXo=
X-Proofpoint-GUID: qek12Cry5gAACGeem1t_ukIdjoBQwmqt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfXyPqv6m2/YjaL
 h6j64QAcdd9Zu5BSqsd1togEHyKTqh+X/oaqvwRhCSw+/zcDgAMdlfCxXrlMaddKOGIBSMPyv+5
 NkKEUQtSW5oygB0WucPxc8tmOYMPgMfAEbCnPFrkvsIJSkRD+Y2lKIsd2PwIkABNvEOsvAYqgPp
 A99XoZfTUiY7VwQSDi6erpWgwuWtk4qMSjURci4PmhuOqt+9jbsWPNsePCuxBLMzyHDoodzkqUO
 fLJ4mFiXrvWFha2arpEv67MHqqjkt5o/8exb1ENzhXc8NFetzWc8pUU+AeryHQiCm1vWkKngBHf
 uQlPYi2fzg6jx25EZh8KE+StcD83tQhZv6nX3BjLVkA9KBD+ilWslk46aVivcLmzjIRyrN1zPkH
 5MrjZJS/U8Go2xSEbWITRurBYSk8fJLpp8ohowoW8+q4a1wvMMhWJniG5+f6wTOOI1YdA12IAQ5
 VM5ahEISRxR6G6WDI9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_024132_693106_102C872D 
X-CRM114-Status: GOOD (  15.87  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCA0OjQ24oCvQU0gSmFnYWRlZXNoIEtvbmEKPGphZ2FkZWVz
aC5rb25hQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gRnJvbTogS3Jpc2huYSBLdXJhcGF0
aSA8a3Jpc2huYS5rdXJhcGF0aUBvc3MucXVhbGNvbW0uY29tPgo+Cj4gUmVnaXN0ZXIgZ2RzY19z
ZXRfaHdfc3RheV9vbiBhcyBzZXRfaHdtb2RlX2RldiBjYWxsYmFjayBmb3IgVVNCIEdEU0NzIHRv
Cj4gYWxsb3cgdGhlIFVTQiBjb25zdW1lciBkcml2ZXJzIHRvIGtlZXAgdGhlIEdEU0MgT04gYmFz
ZWQgb24gdGhlCj4gcmVxdWlyZW1lbnQgaW4gVVNCIGhvc3QgbW9kZS4KPgo+IFNpZ25lZC1vZmYt
Ynk6IEtyaXNobmEgS3VyYXBhdGkgPGtyaXNobmEua3VyYXBhdGlAb3NzLnF1YWxjb21tLmNvbT4K
PiBTaWduZWQtb2ZmLWJ5OiBKYWdhZGVlc2ggS29uYSA8amFnYWRlZXNoLmtvbmFAb3NzLnF1YWxj
b21tLmNvbT4KClJldmlld2VkLWJ5OiBVbGYgSGFuc3NvbiA8dWxmaEBrZXJuZWwub3JnPgoKS2lu
ZCByZWdhcmRzClVmZmUKCgo+IC0tLQo+ICBkcml2ZXJzL2Nsay9xY29tL25lZ2NjLW5vcmQuYyB8
IDUgKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdp
dCBhL2RyaXZlcnMvY2xrL3Fjb20vbmVnY2Mtbm9yZC5jIGIvZHJpdmVycy9jbGsvcWNvbS9uZWdj
Yy1ub3JkLmMKPiBpbmRleCAwZTMzNzM3NDc1ZDk4ZjFjMzc4NTNhNWUyMzQ4MzFkMDNkZDUwYWVj
Li43OGI1ZjU1MWQ2MWQ3ZjhhNWQzNjNhZGIxZjM2NDEzNWZmZTFiM2JmIDEwMDY0NAo+IC0tLSBh
L2RyaXZlcnMvY2xrL3Fjb20vbmVnY2Mtbm9yZC5jCj4gKysrIGIvZHJpdmVycy9jbGsvcWNvbS9u
ZWdjYy1ub3JkLmMKPiBAQCAtMTcxMSw2ICsxNzExLDcgQEAgc3RhdGljIHN0cnVjdCBnZHNjIG5l
X2djY191c2IyMF9wcmltX2dkc2MgPSB7Cj4gICAgICAgICAuY2xrX2Rpc193YWl0X3ZhbCA9IDB4
ZiwKPiAgICAgICAgIC5wZCA9IHsKPiAgICAgICAgICAgICAgICAgLm5hbWUgPSAibmVfZ2NjX3Vz
YjIwX3ByaW1fZ2RzYyIsCj4gKyAgICAgICAgICAgICAgIC5zZXRfaHdtb2RlX2RldiA9IGdkc2Nf
c2V0X2h3X3N0YXlfb24sCj4gICAgICAgICB9LAo+ICAgICAgICAgLnB3cnN0cyA9IFBXUlNUU19P
RkZfT04sCj4gICAgICAgICAuZmxhZ3MgPSBQT0xMX0NGR19HRFNDUiB8IFJFVEFJTl9GRl9FTkFC
TEUsCj4gQEAgLTE3MjMsNiArMTcyNCw3IEBAIHN0YXRpYyBzdHJ1Y3QgZ2RzYyBuZV9nY2NfdXNi
MzFfcHJpbV9nZHNjID0gewo+ICAgICAgICAgLmNsa19kaXNfd2FpdF92YWwgPSAweGYsCj4gICAg
ICAgICAucGQgPSB7Cj4gICAgICAgICAgICAgICAgIC5uYW1lID0gIm5lX2djY191c2IzMV9wcmlt
X2dkc2MiLAo+ICsgICAgICAgICAgICAgICAuc2V0X2h3bW9kZV9kZXYgPSBnZHNjX3NldF9od19z
dGF5X29uLAo+ICAgICAgICAgfSwKPiAgICAgICAgIC5wd3JzdHMgPSBQV1JTVFNfT0ZGX09OLAo+
ICAgICAgICAgLmZsYWdzID0gUE9MTF9DRkdfR0RTQ1IgfCBSRVRBSU5fRkZfRU5BQkxFLAo+IEBA
IC0xNzM1LDYgKzE3MzcsNyBAQCBzdGF0aWMgc3RydWN0IGdkc2MgbmVfZ2NjX3VzYjMxX3NlY19n
ZHNjID0gewo+ICAgICAgICAgLmNsa19kaXNfd2FpdF92YWwgPSAweGYsCj4gICAgICAgICAucGQg
PSB7Cj4gICAgICAgICAgICAgICAgIC5uYW1lID0gIm5lX2djY191c2IzMV9zZWNfZ2RzYyIsCj4g
KyAgICAgICAgICAgICAgIC5zZXRfaHdtb2RlX2RldiA9IGdkc2Nfc2V0X2h3X3N0YXlfb24sCj4g
ICAgICAgICB9LAo+ICAgICAgICAgLnB3cnN0cyA9IFBXUlNUU19PRkZfT04sCj4gICAgICAgICAu
ZmxhZ3MgPSBQT0xMX0NGR19HRFNDUiB8IFJFVEFJTl9GRl9FTkFCTEUsCj4gQEAgLTE3NDcsNiAr
MTc1MCw3IEBAIHN0YXRpYyBzdHJ1Y3QgZ2RzYyBuZV9nY2NfdXNiM19waHlfZ2RzYyA9IHsKPiAg
ICAgICAgIC5jbGtfZGlzX3dhaXRfdmFsID0gMHgyLAo+ICAgICAgICAgLnBkID0gewo+ICAgICAg
ICAgICAgICAgICAubmFtZSA9ICJuZV9nY2NfdXNiM19waHlfZ2RzYyIsCj4gKyAgICAgICAgICAg
ICAgIC5zZXRfaHdtb2RlX2RldiA9IGdkc2Nfc2V0X2h3X3N0YXlfb24sCj4gICAgICAgICB9LAo+
ICAgICAgICAgLnB3cnN0cyA9IFBXUlNUU19PRkZfT04sCj4gICAgICAgICAuZmxhZ3MgPSBQT0xM
X0NGR19HRFNDUiB8IFJFVEFJTl9GRl9FTkFCTEUsCj4gQEAgLTE3NTksNiArMTc2Myw3IEBAIHN0
YXRpYyBzdHJ1Y3QgZ2RzYyBuZV9nY2NfdXNiM19zZWNfcGh5X2dkc2MgPSB7Cj4gICAgICAgICAu
Y2xrX2Rpc193YWl0X3ZhbCA9IDB4MiwKPiAgICAgICAgIC5wZCA9IHsKPiAgICAgICAgICAgICAg
ICAgLm5hbWUgPSAibmVfZ2NjX3VzYjNfc2VjX3BoeV9nZHNjIiwKPiArICAgICAgICAgICAgICAg
LnNldF9od21vZGVfZGV2ID0gZ2RzY19zZXRfaHdfc3RheV9vbiwKPiAgICAgICAgIH0sCj4gICAg
ICAgICAucHdyc3RzID0gUFdSU1RTX09GRl9PTiwKPiAgICAgICAgIC5mbGFncyA9IFBPTExfQ0ZH
X0dEU0NSIHwgUkVUQUlOX0ZGX0VOQUJMRSwKPgo+IC0tCj4gMi41Ni4xCj4KCi0tIApsaW51eC1w
aHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
