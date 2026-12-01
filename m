Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694CF606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 11:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IF/0uN47;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PpiVjA9y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TledpNXT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hWJcp+1jTw9h/oVVEs83UElnoMt5qEAlMdkSbiNQpUE=; b=IF/0uN47K8JtqOWGfsiQrHY4OH
	zR50zOY1fNq5Up8Z60OBiEzRH5EvUdftS6wGORU8jmJGotyG4w5hGnSQ5aQ8mSIrAHwUCN/bpV6Ui
	mhNw9Gu6le3daq9KxkdXp7GCydFrNpTMAe+sQHDwVIPm8jtPuprLG++6dTB48nU1eJ9huK/zyhVRC
	33wKDpR7/JpY6cmp48WMfJ8urlfH/QdxjEIpgUKTigGTvDruLH3U0Z+bhWoXiXME4o/h9SHC+Xq8T
	6IefN1KxrcHDoBfKgRApSk/DZ20qdqiu7wCI/UDHwYftxU0FmNOgIYLKQhAknt+DzDZwyzxArB976
	4zRs4N0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLvd-00000007Xb9-3zPa;
	Tue, 01 Dec 2026 11:21:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLvb-00000007Xae-1aDf
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 11:21:44 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQRUP2313505
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 11:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=; b=PpiVjA9yxPkUG7/T
	WqWwSJ2vS5JorQVIKUHGFJDiotcN6Nx5BMLbu9Jti+aeuiaoifSDQazzioMSN+ST
	9FM59jnNmo/iqO/ozemg6oYoNkQdQxX1rLHCD3+57iYKlzwoKAKvMJ+LlstgjOMf
	UknTJi1zobR6p/neDnkB3QcRTD/aD9ExvBqW6QnHmhmlU7s4b7hH2E5HiEHOpzKq
	kAduyPrRO0q0gW9LVQhgkMifG07fkWoAGYkA+ussx1Opdkh/LGdpsYtQkEkUIS1F
	TtYFbonXopoipWzXff1SRAmGiLrDAMhLNL9CTyY38Mblg/4sFYYc37YWqI6A5U8v
	65vAkw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb621st-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 11:21:42 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a0619b1fe5so9539795b3a.3
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 03:21:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124102; cv=none;
        d=google.com; s=arc-20260327;
        b=Op9twzy7w7Ph345XTIfMJMSKQ1j0/o2gomOVegpTvqd+0DfqZJUqNf3bio5gAEqooO
         N/w6WAOpqh5+bkX16BG1zqKHqQd1qS062MR65rP45+Msfy7ipJe/qOPTa3SuvkTOQH1n
         L6W3TjcLkrsFPiwAgh4MFGcXwyHcf6CU5jFBApO82VX3YcPNbWlGbtFZ0M1wtb2DpCPp
         FHgGsRuvmx5cZ9vUAnl8T/tHAjSUCLnnUH9RcMpIoOvrcnF4oIFxqXpWsBV1yczl42sS
         wZAyp3ad/q6uge9aSzZCYJBNbSUZkxU72sUyHsUwp/gK0pWfaQn8Pf+gNB2jf11wq4gP
         ryIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        fh=qw4QYfdKeFWYwYgDxW0jz1iuZuPg7uIZadk6ljP8JME=;
        b=jlnw90gecPubnVa2r1Az5PJXwZuD77Ayoe+XzJy9n+ISKRQIa0dEw2RZ4H/2PkDhf5
         BhI8vkK3lVjuao/gmUDCp9Ig+BnidF1TsV5tHcY23peYVWgdUFB7y9MCTQSRFA6MBO1b
         jp1QnYw3+rnPWWv5w2bEg8vXrHqcRbhxrl1Za0MfQsORDpcm2B4JkTvAzE1pltQxay6s
         bwY1PV2zDvncTloPR9ih44Kj5RB9tTgmb4sh7deZEOl8p40eOCgz+zZtSfE3JVNojjl2
         y+np1Fb06xLW5JnZN52Duqg+aqKZBvItGMUnxfiS5bETPOcwGGvhQAuYxhwsdWCI8NZd
         NydQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124102; x=1796728902; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        b=TledpNXTrBvSLD9WcjfgBjtdRG5HRvZt1jmVXHCEx+mnYkgmAYDQJWHgS1swbeVOnm
         pa3gN+fms4kmjYsjIsj/0mH6WczolsbUeb9XOPnDl9TjqH0OHaVEh1WMFh0BbdYfl34V
         IqUZkhN5JgDeOgWoKwDfs+gvNv23gOsto7lJWHKdM/NxRFLuSc3aDi//XpBnaebUhItQ
         zzvA/bObl/DxBWPiQVr5KxlQkPpYqL9gQ3tkrzpzlHEvxvfA9ZEyW9YaYZm1IuXVQ+IM
         +F3Na+zQbUep/fnwTjp7Ae6kZxwRzNlg45PuMYEA3GSOjX2MenAmx8JiyX3b9iht5eZJ
         2tKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124102; x=1796728902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        b=VgkKpEPlZiiSiOCG8laqL7uKZZpvwGSWzU6IBZf1Mni0u0wnaYG0YHorSX6z4YWw/R
         q5kLlGpvsyg4Ky1Q6UrGXwkp3kHwpPFAwyA+tXJnJInAzUrHlXmrEupkUQZXm7WZ2z+W
         RztN1DxghHwA3LTLPHRkJKu8HEWl+VJbW3FhyYBu4eAypAymV94zlUqdpTBXdSwSexHu
         iivmhDJHnNYwcNoPKYf4raP+D2+g8yUMBEsc5eC4Ax4xr/Pdsd5+V+jASm7+Z4RGak4y
         HZRRLoPU1YBm40ULrqEy7fEj9+5HglgNW5iv/N9fJtstJLEE2scGLRt0NgIsSi4oFKYF
         6OxQ==
X-Forwarded-Encrypted: i=1; AL+hErFZlnt7xU6wnCDJj+Cf+y8QG2lFM+qfj/UrStMtw3VVhuOEawrbqzwUv0UCK7mGk1wv5oIBrJGZges=@lists.infradead.org
X-Gm-Message-State: APuU4Z9xmgYHyGT9q5gkaROi6g9Iqyi8Hv2Az/Xp7a8d2oAcMbqb1uHZ
	s/JDJzxnYSOH/kdE4pd/e4Yrc2PF49XF97oAGPjzrGsS1HCYoTxcyf7DvzRmRFMgz+V25cIZahZ
	e15H7o19fXqn5H/A/8aZpuzIvjnLSYweghziAZ8qUG+K7iudTk/VoSS+SQPwM+XWAMFWOD+3GLo
	xM5aFTznRJPb5pbiVy3AwEkw/EQh72C63F+tkI9TOpOpo=
X-Gm-Gg: AZFdTZfFVYi2lRAM8+EdDMi5+M2GDzjRA1aGRkxVdVHR9om1Ylqh+NeFxMshLBxBh+q
	IKjuXbyivB/QPd5gAC/W9Iy2x8Z9mKBMVoRIfnQ6FIPhe5iuVVLfJBVCXXEXy13UAdW6Orb3n3W
	LTYCL8Pp4SgIg2z6otK1EEXTzK6nRRbxg929mwynHzJtUWb30jl42DWh9/KQ==
X-Received: by 2002:a05:6a00:14c9:b0:8b6:2ff7:ab9c with SMTP id d2e1a72fcca58-8c87c09e818mr32375211b3a.27.1796124102092;
        Tue, 01 Dec 2026 03:21:42 -0800 (PST)
X-Received: by 2002:a05:6a00:14c9:b0:8b6:2ff7:ab9c with SMTP id
 d2e1a72fcca58-8c87c09e818mr32375196b3a.27.1796124101591; Tue, 01 Dec 2026
 03:21:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:21:29 +0100
X-Gm-Features: Aa3M54obKiCHXX9ipsvzmxLeD2ab41juJaiUlS0azHKK4-sIOz4o3nulxhqxAj0
Message-ID: <CAPx+jO8zmqEo+VN33zk4+sAMLU6Wd8k+mUX32RDsihbEQ_d0Yw@mail.gmail.com>
Subject: Re: [PATCH 0/8] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay
 enabled across suspend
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfXwu7eu9B0Ixj1
 fCCRJ5qNJa9anowgrovKr/CPN97lx3sK9Noq3wtpsXk0Kq2LtJ6ZvICTj5PWwmI7a4NysgBAgBz
 m9O9kf1Cjw4vZj9GG+uJNyDnO6gr5ww=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX4VP12CTJ7Im1
 RYe2kmd/D1QKAB/+JDhlnuWjnh8YHW9rHTjCryohE8Iaf7o3D9ZDnZBJCe2mUxUh5gnyvj6TEsF
 y4QVzD0c4Dx3rcKuxyEjyjvXYz2lDW6+j5Ivi+XGNDKLIJOcZ4t7RTFDGKRMGsxt3Lt2WRTN3zr
 CDyJ4H74cvHDlt8cCfUsOHB0xumtRcSpYHRRnIQJ4DCk3eDpzdgWy638v1tMTGRvFUV4GtJwyb8
 NMeS3OxqaIwW1Tfzd41V2yIVUcRc70UZtT8eXbTxLwTuQzDMIo+HzDd2u2YOWZmeebg9zFlFpli
 eGdPC/Wsn1fK1y45t+/haEDEHv/GDaCqWdMIebBQaNfdE0WBftwCqfSrDIA0CRcdHh+/qS1yewP
 eKU9W7i0DJ7kx8zCiVNY62JDgQXCNRqKr+iDNsaGkSabrVtAU7lhiydF/Ns9tjhub4ytjPTWz+i
 5XIAf/884kodiVfJrrw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0eadc6 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=yxY-ol-KuWQ-sZKbbu8A:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: gQgXokM-roQaAybXIhefvUYEGYwrJn7g
X-Proofpoint-GUID: gQgXokM-roQaAybXIhefvUYEGYwrJn7g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032143_423626_9B051AE7 
X-CRM114-Status: GOOD (  21.98  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgNzo1OeKAr1BNIEphZ2FkZWVzaCBLb25hCjxqYWdhZGVl
c2gua29uYUBvc3MucXVhbGNvbW0uY29tPiB3cm90ZToKPgo+IFVTQiBhbmQgUENJZSBHRFNDcyBv
biBzb21lIFF1YWxjb21tIHBsYXRmb3JtcyBuZWVkIHRvIHJlbWFpbiBlbmFibGVkCj4gYWNyb3Nz
IHN5c3RlbSBzdXNwZW5kIGZvciBjZXJ0YWluIHVzZSBjYXNlcywgc3VjaCBhcyBVU0IgaG9zdCBt
b2RlIGFuZAo+IFBDSWUgbm9uLUQzY29sZC4gVGhlc2UgR0RTQ3MgY3VycmVudGx5IHVzZSBQV1JT
VFNfUkVUX09OLCB3aGljaCBrZWVwcwo+IHRoZW0gZW5hYmxlZCBhZnRlciB0aGVpciBmaXJzdCBl
bmFibGUgZXZlbiB3aGVuIGNvbnN1bWVycyBubyBsb25nZXIKPiByZXF1aXJlIHRoZW0uCj4KPiBU
aGVzZSBHRFNDcyBoYXZlIGEgSFcgbWVjaGFuaXNtIHRvIHN0YXkgZW5hYmxlZCBkdXJpbmcgc3Vz
cGVuZCB3aGlsZQo+IGFsbG93aW5nIHRoZSBwYXJlbnQgdm9sdGFnZSByYWlscyB0byB0dXJuIG9m
Ziwgd2l0aCBIVyBoYW5kbGluZyB0aGUKPiBwYXJlbnQgdHJhbnNpdGlvbiB0byBhY3RpdmUgdm9s
dGFnZSByYWlscy4gVXNlIHRoZSBleGlzdGluZyBHZW5QRAo+IGh3bW9kZSBpbnRlcmZhY2UgdG8g
bGV0IGNvbnN1bWVycyByZXF1ZXN0IHRoaXMgYmVoYXZpb3Igb25seSB3aGVuCj4gcmVxdWlyZWQs
IGFuZCBjbGVhciBpdCBvbmNlIG5vIGxvbmdlciBuZWVkZWQsIGFsbG93aW5nIHRoZSBHRFNDIHRv
IGJlCj4gcG93ZXJlZCBvZmYgd2hlbiB1bnVzZWQuCj4KPiBUaGlzIHNlcmllcyBhZGRzIHRoZSBz
ZXRfaHdtb2RlX2RldiBjYWxsYmFjayBmb3IgVVNCIGFuZCBQQ0llIEdEU0NzIG9uCj4gUXVhbGNv
bW0gR2x5bXVyLCBRQ1M2MTUgYW5kIFNoaWtyYSBwbGF0Zm9ybXMsIGFuZCB1cGRhdGVzIHRoZSBj
b3JyZXNwb25kaW5nCj4gVVNCIGFuZCBQQ0llIGNvbnN1bWVyIGRyaXZlcnMgdG8gdXNlIGRldl9w
bV9nZW5wZF9zZXRfaHdtb2RlKCkgdG8gY29udHJvbAo+IHRoZSBHRFNDIGR5bmFtaWNhbGx5Lgo+
Cj4gVGhlIGNsb2NrIGFuZCBVU0IgZHJpdmVyIHBhdGNoZXMgbmVlZCB0byBiZSBwaWNrZWQgdG9n
ZXRoZXIgb24gR2x5bXVyCj4gdG8gYXZvaWQgZnVuY3Rpb25hbCBpc3N1ZXMsIHNpbmNlIHRoZSBl
eGlzdGluZyBSRVRfT04gZmxhZyBpcyByZW1vdmVkCj4gaW4gdGhpcyBzZXJpZXMuIFRoaXMgYXBw
cm9hY2ggY2FuIGJlIGV4dGVuZGVkIHRvIG1vcmUgdGFyZ2V0cyBpbiB0aGUKPiBmdXR1cmUuCj4K
PiBUaGlzIHNlcmllcyBpcyBiYXNlZCBvbiB0b3Agb2YgYmVsb3cgcW1wIHBoeSBzdXNwZW5kL3Jl
c3VtZSBzZXJpZXMgYW5kCj4gZGVwZW5kcyBvbiBpdDoKPiBodHRwczovL2xvcmUua2VybmVsLm9y
Zy9hbGwvMjAyNjExMTMxMDMxMTEuMTU2NDc2LTEtcHJhc2hhbnRoLmtAb3NzLnF1YWxjb21tLmNv
bS8KPgo+IFNpZ25lZC1vZmYtYnk6IEphZ2FkZWVzaCBLb25hIDxqYWdhZGVlc2gua29uYUBvc3Mu
cXVhbGNvbW0uY29tPgo+IC0tLQo+IEphZ2FkZWVzaCBLb25hICg0KToKPiAgICAgICBjbGs6IHFj
b206IGdkc2M6IFVzZSBHZW5QRCBod21vZGUgdG8ga2VlcCBHRFNDIGVuYWJsZWQgYWNyb3NzIHN1
c3BlbmQKPiAgICAgICBjbGs6IHFjb206IGdjYy1nbHltdXI6IFJlZ2lzdGVyIHNldF9od21vZGVf
ZGV2IGNhbGxiYWNrIGZvciBVU0IsIFBDSWUgR0RTQ3MKPiAgICAgICBjbGs6IHFjb206IGdjYy1x
Y3M2MTU6IFJlZ2lzdGVyIHNldF9od21vZGVfZGV2IGNhbGxiYWNrIGZvciBVU0IsIFBDSWUgR0RT
Q3MKPiAgICAgICBjbGs6IHFjb206IGdjYy1zaGlrcmE6IFJlZ2lzdGVyIHNldF9od21vZGVfZGV2
IGNhbGxiYWNrIGZvciBVU0IsIFBDSWUgR0RTQ3MKPgo+IEtyaXNobmEgQ2hhaXRhbnlhIENodW5k
cnUgKDEpOgo+ICAgICAgIFBDSTogcWNvbTogS2VlcCBHRFNDIGVuYWJsZWQgZHVyaW5nIG5vbi1E
M2NvbGQgc3VzcGVuZAo+Cj4gS3Jpc2huYSBLdXJhcGF0aSAoMSk6Cj4gICAgICAgdXNiOiBkd2Mz
OiBxY29tOiBBZGQgc3VwcG9ydCB0byBrZWVwIEdEU0MgT24gZHVyaW5nIGhvc3QgbW9kZSBidXMg
c3VzcGVuZAo+Cj4gUHJhc2hhbnRoIEsgKDIpOgo+ICAgICAgIHBoeTogcWNvbTogY29tYm86IEtl
ZXAgdGhlIFBIWSBHRFNDIE9OIGR1cmluZyBob3N0IGJ1cyBzdXNwZW5kCj4gICAgICAgcGh5OiBx
Y29tOiB1c2I6IEtlZXAgdGhlIFBIWSBHRFNDIE9OIGR1cmluZyBob3N0IGJ1cyBzdXNwZW5kCj4K
PiAgZHJpdmVycy9jbGsvcWNvbS9nY2MtZ2x5bXVyLmMgICAgICAgICAgICAgfCA0NiArKysrKysr
KysrKysrKysrKysrKysrKystLS0tLS0tCj4gIGRyaXZlcnMvY2xrL3Fjb20vZ2NjLXFjczYxNS5j
ICAgICAgICAgICAgIHwgIDMgKysKPiAgZHJpdmVycy9jbGsvcWNvbS9nY2Mtc2hpa3JhLmMgICAg
ICAgICAgICAgfCAgMyArKwo+ICBkcml2ZXJzL2Nsay9xY29tL2dkc2MuYyAgICAgICAgICAgICAg
ICAgICB8IDIxICsrKysrKysrKysrKysrCj4gIGRyaXZlcnMvY2xrL3Fjb20vZ2RzYy5oICAgICAg
ICAgICAgICAgICAgIHwgIDIgKysKPiAgZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1x
Y29tLmMgICAgfCAgNiArKysrCj4gIGRyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1j
b21iby5jIHwgMTQgKysrKysrKysrKwo+ICBkcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1x
bXAtdXNiLmMgICB8IDE1ICsrKysrKysrKysKPiAgZHJpdmVycy91c2IvZHdjMy9kd2MzLXFjb20u
YyAgICAgICAgICAgICAgfCAgNCArKysKPiAgOSBmaWxlcyBjaGFuZ2VkLCAxMDQgaW5zZXJ0aW9u
cygrKSwgMTAgZGVsZXRpb25zKC0pCj4gLS0tCj4gYmFzZS1jb21taXQ6IDQ3NTg4ZTRjMTZkODg3
NmQzMDU4YmNlYzAzMGVkOGEwMTY3OTRiOWUKPiBjaGFuZ2UtaWQ6IDIwMjYxMTI2LXVzYi1wY2ll
LWdkc2Mtc3VzcGVuZC03YTk5YzZiNjI0MDYKPiBwcmVyZXF1aXNpdGUtbWVzc2FnZS1pZDogMjAy
NjExMTMxMDMxMTEuMTU2NDc2LTEtcHJhc2hhbnRoLmtAb3NzLnF1YWxjb21tLmNvbQo+IHByZXJl
cXVpc2l0ZS1wYXRjaC1pZDogZDM5ZDhjZjA3NTU5NWI2NjhlODVmYmM2YzNjZjcyMzRjMzE4NjAy
ZQo+IHByZXJlcXVpc2l0ZS1wYXRjaC1pZDogNWY3NDIxZmE5MzEyYTg0NjYxZmY0YTg3ZTk0NmYz
MTVlOGRjMjdlOAo+Cj4gQmVzdCByZWdhcmRzLAo+IC0tCj4gSmFnYWRlZXNoIEtvbmEgPGphZ2Fk
ZWVzaC5rb25hQG9zcy5xdWFsY29tbS5jb20+Cj4KCkZvciB0aGUgc2VyaWVzLCBmZWVsIGZyZWUg
dG8gYWRkOgoKUmV2aWV3ZWQtYnk6IFVsZiBIYW5zc29uIDx1bGZoQGtlcm5lbC5vcmc+CgpLaW5k
IHJlZ2FyZHMKVWZmZQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcGh5Cg==
