Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA994606A321
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=451RFJmy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AC44yMAX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J7vdk3DkF4ra8l8/dJQKAfMPr+73I7+DXSdXcZ2+sw8=; b=451RFJmyMseZNF6xhi7lOnfLl2
	uIViwHlOwLzXjvUc4dOaHjENoi/mpEW+9TWJMbQdIVd6TzOCvDWgxF3Q57KRcvTp0MG+ZZApKw6Vx
	1Ti+KaB/5VlDnCKHrEI1Lc84wlY8N1Mj2qUdAto/UmVznOX+ThhINeVzLvn+OiVbZcVkT83aCex4n
	ljPMIORsyTbwGIquKpdRIvU2EEayGRjX/NUpcVcGym0S9p1Qa6YzX0I0fHjXO4W7njw/cQNbGH4Sk
	l7ut27aknRKlXtns+uJDcn6u6gwdzV5j3RczXD5heORmGg8iT6pes6D1fExnAj/8W5nNt4GG5pPTt
	ikw22/dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWLt-0000000BH5z-1IEU;
	Tue, 15 Dec 2026 17:30:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWLl-0000000BH5E-0ovC
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:30:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E0271433AD;
	Tue, 15 Dec 2026 17:30:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA321F0156A;
	Tue, 15 Dec 2026 17:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355803;
	bh=VwL54Yc5XPZWLKjHtp4wv811HRmiWGxeyQv8BHCMuTY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AC44yMAXARHeHy+chhOQvVYkI33MS4nrnPFkHybEAjbPsFWSW8YGKabfjaIOT/t4u
	 buMlcu+MwV+YpMRg/QmMsO+Wnks+w7cauceNfWKRx5xTVxRuqS6ndtdAhnr60VWOcD
	 Z8eiERDIc7HxBC9dRHlDMdw6KyIUDbRYIUd2QVyf40vG9omOTeqiEiF98hUFv/pvhW
	 Ijgas963Hc6JIooEFXyPXb3grTt3PotDtQTDv5AskjgTltWAqvIN/NtgPaANX7IS6T
	 W1k3yf00pZnj6St++vl8fXOBiTNDzWxj+P+Id2Vz/3Wvzo+srmyGGrLVpNoV5iE/c/
	 CbwfV1OBlw03Q==
Message-ID: <sashiko-outbox-271162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/14] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb3-v2-2-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-2-355309fd8af2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:30:02 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHBoeTog
b21pdCByZXNldHMgZm9yIE1TTTg5NzQgR0NDX1VTQjNfUEhZX0JDUgotLQoKY29tbWl0IDFkYmRl
ZDU3N2Y5YTliMWRjNzAzMDYxNTM0YzY1MTljZDgyMTg0ZTcKQXV0aG9yOiBEbWl0cnkgQmFyeXNo
a292IDxkbWl0cnkuYmFyeXNoa292QG9zcy5xdWFsY29tbS5jb20+CgpkdC1iaW5kaW5nczogcGh5
OiBxY29tLGlwcTgwNngtdXNiLXBoeS1zczogYWRkIE1TTTg5NzQgU1MgUEhZCgpUaGlzIGNvbW1p
dCBhZGRzIHRoZSBxY29tLG1zbTg5NzQtdXNiLXBoeS1zcyBjb21wYXRpYmxlIHN0cmluZyB0byB0
aGUKSVBRODA2eCBVU0IgU3VwZXJTcGVlZCBQSFkgZGV2aWNldHJlZSBiaW5kaW5nLgoKPiBkaWZm
IC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9xY29tLGlwcTgw
NngtdXNiLXBoeS1zcy55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Bo
eS9xY29tLGlwcTgwNngtdXNiLXBoeS1zcy55YW1sCj4gaW5kZXggNmNmNWM2YzA2MDcyYy4uNjdm
ODY1MjFjNTgwNiAxMDA2NDQKPiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGlu
Z3MvcGh5L3Fjb20saXBxODA2eC11c2ItcGh5LXNzLnlhbWwKPiArKysgYi9Eb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3Fjb20saXBxODA2eC11c2ItcGh5LXNzLnlhbWwKPiBA
QCAtMTYsNyArMTYsOSBAQCBkZXNjcmlwdGlvbjoKPiAgCj4gIHByb3BlcnRpZXM6Cj4gICAgY29t
cGF0aWJsZToKPiAtICAgIGNvbnN0OiBxY29tLGlwcTgwNngtdXNiLXBoeS1zcwo+ICsgICAgZW51
bToKPiArICAgICAgLSBxY29tLGlwcTgwNngtdXNiLXBoeS1zcwo+ICsgICAgICAtIHFjb20sbXNt
ODk3NC11c2ItcGh5LXNzCgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoaXMgYmluZGluZyBhbHNv
IGRlZmluZSBhIHJlc2V0cyBwcm9wZXJ0eSBmb3IgcWNvbSxtc204OTc0LXVzYi1waHktc3M/CgpN
U004OTc0IEdDQyBwcm92aWRlcyBhIGRlZGljYXRlZCBHQ0NfVVNCM19QSFlfQkNSIHJlc2V0IGFs
b25nc2lkZQpHQ0NfVVNCXzMwX0JDUiAoaW4gZ2NjX21zbTg5NzRfcmVzZXRzIGFuZAppbmNsdWRl
L2R0LWJpbmRpbmdzL3Jlc2V0L3Fjb20sZ2NjLW1zbTg5NzQuaCkuICBUaGUgRFdDMyBjb250cm9s
bGVyIGJpbmRpbmcKKERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91c2IvcWNvbSxz
bnBzLWR3YzMueWFtbCkgb25seSBhbGxvd3MgYQpzaW5nbGUgcmVzZXQsIHdoaWNoIGlzIHVzZWQg
Zm9yIEdDQ19VU0JfMzBfQkNSLgoKQmVjYXVzZSB0aGlzIHNjaGVtYSBlbmZvcmNlcyBhZGRpdGlv
bmFsUHJvcGVydGllczogZmFsc2UsIE1TTTg5NzQgZGV2aWNldHJlZXMKY2Fubm90IGRlc2NyaWJl
IEdDQ19VU0IzX1BIWV9CQ1Igb24gdGhlIFNTIFBIWSBub2RlIHdpdGhvdXQgZmFpbGluZwpkdGJz
X2NoZWNrLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIxNS1tc204OTc0LXVzYjMtdjItMC0zNTUzMDlmZDhhZjJAb3NzLnF1YWxj
b21tLmNvbT9wYXJ0PTIKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXBoeQo=
