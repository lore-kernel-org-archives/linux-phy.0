Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F732606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 22:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3y+OE3gs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Si5CWu1q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yH62B+zoaBIpMcexacTjK0XKplM0I/ure7/t8/sLqu0=; b=3y+OE3gsZ7ej7tKml59gFoPAFA
	bgmYSBY221pifzycC1oxBUU1EDxvLZym7ErCljPk9aT6RmM7jAUPfqj8RdrMvdV3RgxHvVwTd15hW
	f/efFc4P0KLRQG6fDRu5N9hbDzumHb2oup7IUcZA4DJ+QYCk1frPgMLvhd0fbqVN7elr6rXxe8iPT
	QjYwPAoNm9WjdEBt+tIWhPmUrBPlyor/Ke45W8YBz1FWzFQ1VAk2hq/yF6NiqAK0iAImyCcrU4IVK
	9IwRSaggBeoy19B08HyxU1+i9p6s4u2SMH0vHm/UqOOt1RkRs7bP9g1JO6GtkwKs2NhhMuFpsrxz5
	FCUHj4gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbq7-00000001g6I-40FN;
	Fri, 04 Dec 2026 22:33:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbpu-00000001g5B-3Iwr
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 22:33:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C594A61CD1;
	Fri,  4 Dec 2026 22:33:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21DE41F0093B;
	Fri,  4 Dec 2026 22:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796423581;
	bh=iY6zmL462r1MdVQ04qWsiw606X5Dg/T/MnW5n3nph7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Si5CWu1q7ua0lsdp5BqsiX+dncfwx7P2hKmnC2vT+LLRrLAyATdb/KfWyFInxuJm1
	 NlNnTa7v9i1ohbr51XTOlwlm2ScCR8bTGvJHrmRdglTfff6LAd3gyDwfj8BkjQZnSh
	 Dk1jVnMzBeJO8qJYqp1F7utC8uq1ekyuIxnc2cVjCdioUZYdrUn6FiOewad/h2udC2
	 ckjHnvyvijgN1NHCDrGswXWydfUaWJdwjvtQsLxwvTkN2h+0gvxk3rnPCZjakmXKep
	 HBfdJ9Hz2LgwdL75hFl2UUgNI86lrndnBZRLzWDOZJ4lr+O7ZL09eZfGi0T1eyyPmm
	 O5M6oB7rhlXNQ==
Message-ID: <sashiko-outbox-250760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] dt-bindings: PCI: Describe the CS7542 host
 controller
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-pci@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261205-b4-cs7542-pcie-v4-4-6d0101b281b4@gmail.com>
References: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
 <20261205-b4-cs7542-pcie-v4-4-6d0101b281b4@gmail.com>
Date: Fri, 04 Dec 2026 22:33:00 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGR0LWJpbmRpbmdzOiBwY2k6
IFJvb3QgUG9ydCB1c2VzIGFkZGl0aW9uYWxQcm9wZXJ0aWVzOiB0cnVlCi0gW0xvd10gZHQtYmlu
ZGluZ3M6IHBjaTogUm9vdCBQb3J0IHJlZ2V4IGFsbG93cyBleHRyYSBub24tZXhpc3RlbnQKICBw
b3J0cwotIFtMb3ddIGR0LWJpbmRpbmdzOiBwY2k6IHJlZHVuZGFudCBsZWdhY3kgcGh5LW5hbWVz
IGZvciBzaW5nbGUgUEhZCi0tCgpjb21taXQgNzliNTU2MzUzNTU4MzRhMmVkZDM4NzVhZDBjMDEy
NjQzYjQ5YWIzOQpBdXRob3I6IEZpbCBEdW5za3kgPGZpbGlwcC5kdW5za3lAZ21haWwuY29tPgoK
ZHQtYmluZGluZ3M6IFBDSTogRGVzY3JpYmUgdGhlIENTNzU0MiBob3N0IGNvbnRyb2xsZXIKClRo
aXMgY29tbWl0IGFkZHMgdGhlIERldmljZSBUcmVlIGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgQ29y
dGluYSBTeXN0ZW1zCkNTNzU0MiBEZXNpZ25XYXJlLWJhc2VkIFBDSWUgaG9zdCBjb250cm9sbGVy
LCBkb2N1bWVudGluZyBpdHMgcmVnaXN0ZXIKd2luZG93cywgY2xvY2ssIHJlc2V0LCBQSFksIGNv
bWJpbmVkIGludGVycnVwdCwgSU5UeCBkb21haW4sIGFuZCBzaW5nbGUKUm9vdCBQb3J0IG5vZGUu
Cgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGNpL2Nv
cnRpbmEsY3M3NTQyLXBjaWUueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5n
cy9wY2kvY29ydGluYSxjczc1NDItcGNpZS55YW1sCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBp
bmRleCAwMDAwMDAwMDAwMDAwLi42NGNkN2M3NDQ4NTEzCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBi
L0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9wY2kvY29ydGluYSxjczc1NDItcGNp
ZS55YW1sCj4gQEAgLTAsMCArMSwxNTcgQEAKClsgLi4uIF0KCj4gKyAgcGh5czoKPiArICAgIG1h
eEl0ZW1zOiAxCj4gKwo+ICsgIHBoeS1uYW1lczoKPiArICAgIGNvbnN0OiBwY2llCgpbU2V2ZXJp
dHk6IExvd10KSXMgcGh5LW5hbWVzIG5lZWRlZCBoZXJlIGZvciBhIHNpbmdsZSBQSFk/CgpUaGUg
c2luZ2xlIGNsb2NrIGFuZCByZXNldCBwcm9wZXJ0aWVzIGluIHRoaXMgYmluZGluZyBvbWl0IC1u
YW1lcywgYW5kCmRldm1fcGh5X2dldChkZXYsIE5VTEwpIHJlc29sdmVzIGluZGV4IDAgd2l0aG91
dCBpdC4gIEluIGFkZGl0aW9uLApzbnBzLGR3LXBjaWUtY29tbW9uLnlhbWwgY2F0ZWdvcml6ZXMg
InBjaWUiIGFzIGEgdmVuZG9yLXNwZWNpZmljIG5hbWUgdG8KYXZvaWQgaW4gbmV3IGJpbmRpbmdz
IGluIGZhdm9yIG9mIGdlbmVyaWMgbmFtZXMgbGlrZSAicGNpZTAiLgoKQ29uc2lkZXIgZHJvcHBp
bmcgcGh5LW5hbWVzLCBvciB1c2luZyAicGNpZTAiIGlmIGl0IGlzIGtlcHQuCgpbIC4uLiBdCgo+
ICtwYXR0ZXJuUHJvcGVydGllczoKPiArICAiXnBjaWVAWzAtOWEtZl0rLFswLTddJCI6CgpbU2V2
ZXJpdHk6IExvd10KRG9lcyB0aGlzIHBhdHRlcm4gYWxsb3cgZXh0cmEgbm9uLWV4aXN0ZW50IFJv
b3QgUG9ydCBub2RlcyBhbmQgaW52YWxpZApQQ0kgZGV2aWNlIG51bWJlcnMgYWJvdmUgMHgxZiB0
byBwYXNzIGR0YnNfY2hlY2s/CgpUaGUgZGVzY3JpcHRpb24gc3RhdGVzIHRoZXJlIGlzIGEgc2lu
Z2xlIFJvb3QgUG9ydCBhbmQgcmVxdWlyZWQgYWxyZWFkeQpmaXhlcyBpdCB0byBwY2llQDAsMC4g
IERlZmluaW5nIHBjaWVAMCwwIGRpcmVjdGx5IHVuZGVyIHByb3BlcnRpZXMgKG9yCm5hcnJvd2lu
ZyB0aGUgcGF0dGVybiB0byBecGNpZUAwLDAkKSB3b3VsZCBtYXRjaCB0aGUgaGFyZHdhcmUgdG9w
b2xvZ3kuCgo+ICsgICAgdHlwZTogb2JqZWN0Cj4gKyAgICAkcmVmOiAvc2NoZW1hcy9wY2kvcGNp
LXBjaS1icmlkZ2UueWFtbCMKPiArICAgIGFkZGl0aW9uYWxQcm9wZXJ0aWVzOiB0cnVlCgpbU2V2
ZXJpdHk6IExvd10KU2hvdWxkIHRoaXMgdXNlIHVuZXZhbHVhdGVkUHJvcGVydGllczogZmFsc2Ug
aW5zdGVhZCBvZgphZGRpdGlvbmFsUHJvcGVydGllczogdHJ1ZT8KClNldHRpbmcgYWRkaXRpb25h
bFByb3BlcnRpZXM6IHRydWUgZGlzYWJsZXMgc2NoZW1hIHZhbGlkYXRpb24gb2YgdW5rbm93bgpv
ciBtaXNzcGVsbGVkIHByb3BlcnRpZXMgKHN1Y2ggYXMgYSB0eXBvZWQgcmVzZXQtZ3BpbykgaW5z
aWRlIHRoZSBSb290ClBvcnQgbm9kZS4gIFdpdGggdW5ldmFsdWF0ZWRQcm9wZXJ0aWVzOiBmYWxz
ZSwgYWxsIHByb3BlcnRpZXMgZnJvbQpwY2ktcGNpLWJyaWRnZS55YW1sIHJlbWFpbiBhbGxvd2Vk
IHdoaWxlIHVuZXhwZWN0ZWQgb25lcyBhcmUgY2F1Z2h0LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNS1iNC1jczc1NDItcGNp
ZS12NC0wLTZkMDEwMWIyODFiNEBnbWFpbC5jb20/cGFydD00CgotLSAKbGludXgtcGh5IG1haWxp
bmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
